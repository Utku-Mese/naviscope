package com.naviscope.naviscope

import android.Manifest
import android.content.Context
import android.content.pm.PackageManager
import android.location.GnssStatus
import android.location.Location
import android.location.LocationListener
import android.location.LocationManager
import android.location.OnNmeaMessageListener
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.SystemClock
import androidx.core.content.ContextCompat
import androidx.core.location.LocationManagerCompat
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.Result

/**
 * GnssTelemetryPlugin
 *
 * Bridges Android LocationManager + GnssStatus.Callback to Flutter via:
 *   - MethodChannel: naviscope/gnss  (control + capability detection)
 *   - EventChannel:  naviscope/telemetry_stream  (live TelemetryFrame stream)
 *
 * The event channel carries two kinds of maps:
 *   - frames, matching TelemetryFrame.fromMap() on the Dart side; "location"
 *     and "gnss" are each null while there is nothing to report
 *   - {"status": "ok" | "permissionDenied" | "locationDisabled" | "noProvider"}
 *
 * The receivers run only while Dart listens to the event channel. Everything
 * here happens on the main thread.
 */
class GnssTelemetryPlugin : FlutterPlugin, MethodChannel.MethodCallHandler,
    EventChannel.StreamHandler {

    private companion object {
        /** A GPS fix this recent wins over network and fused positions. */
        const val FRESH_FIX_MS = 5_000L
        const val UPDATE_INTERVAL_MS = 1_000L
    }

    private lateinit var context: Context
    private lateinit var methodChannel: MethodChannel
    private lateinit var eventChannel: EventChannel

    private var eventSink: EventChannel.EventSink? = null
    private val mainHandler = Handler(Looper.getMainLooper())

    private var locationManager: LocationManager? = null
    private var gnssCallback: GnssStatus.Callback? = null
    private var nmeaListener: OnNmeaMessageListener? = null
    private var locationListener: LocationListener? = null
    private val registeredProviders = mutableSetOf<String>()
    private var registeredWithFine = false

    // Latest data — merged on each update
    private var latestLocation: Location? = null
    private var latestGnssStatus: GnssStatus? = null

    /** Whether the last reported status was "ok". */
    private var isAvailable = false

    /** Geoid height above the WGS84 ellipsoid, from NMEA GGA sentences. */
    private var geoidSeparation: Double? = null

    // ── FlutterPlugin ─────────────────────────────────────────────────────────

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        context = binding.applicationContext
        locationManager =
            context.getSystemService(Context.LOCATION_SERVICE) as? LocationManager

        methodChannel = MethodChannel(binding.binaryMessenger, "naviscope/gnss")
        methodChannel.setMethodCallHandler(this)

        eventChannel = EventChannel(binding.binaryMessenger, "naviscope/telemetry_stream")
        eventChannel.setStreamHandler(this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        stopListening()
        eventSink = null
        methodChannel.setMethodCallHandler(null)
        eventChannel.setStreamHandler(null)
    }

    // ── MethodChannel.MethodCallHandler ──────────────────────────────────────

    override fun onMethodCall(call: MethodCall, result: Result) {
        when (call.method) {
            "getCapabilities" -> result.success(buildCapabilities())
            "startListening" -> {
                startListening()
                result.success(null)
            }
            "stopListening" -> {
                stopListening()
                result.success(null)
            }
            "requestPermission" -> {
                // Runtime permission UX is driven from Dart (permission_handler).
                // Keep this for diagnostics / callers that only need current status.
                val granted = hasLocationPermission()
                result.success(if (granted) "granted" else "denied")
            }
            else -> result.notImplemented()
        }
    }

    // ── EventChannel.StreamHandler ────────────────────────────────────────────

    override fun onListen(arguments: Any?, sink: EventChannel.EventSink?) {
        eventSink = sink
        startListening()
    }

    override fun onCancel(arguments: Any?) {
        stopListening()
        eventSink = null
    }

    // ── Location + GNSS setup ─────────────────────────────────────────────────

    /**
     * Idempotent. Does nothing while no one listens to the event channel, so a
     * stray method call can never leave the GNSS receiver running. Calling it
     * again picks up a permission change and re-sends the current status.
     */
    private fun startListening() {
        if (eventSink == null) return
        val lm = locationManager
        if (lm == null || !hasLocationPermission()) {
            stopListening()
            emitStatus()
            return
        }

        val fine = hasFineLocationPermission()
        if (registeredProviders.isNotEmpty() && fine != registeredWithFine) {
            stopListening()
        }
        registeredWithFine = fine

        registerLocationUpdates(lm)
        if (fine) {
            registerGnssStatus(lm)
            registerNmea(lm)
        }
        // Without a position there is nothing new to say before the first
        // satellite status, which follows within a second.
        if (emitStatus() && (latestLocation ?: lastKnownLocation()) != null) emitFrame()
    }

    private fun registerLocationUpdates(lm: LocationManager) {
        val listener = locationListener ?: createLocationListener().also {
            locationListener = it
        }
        val wanted = mutableListOf(
            LocationManager.GPS_PROVIDER,
            LocationManager.NETWORK_PROVIDER
        )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            wanted.add(LocationManager.FUSED_PROVIDER)
        }
        val available = lm.allProviders
        for (provider in wanted) {
            if (provider in registeredProviders || provider !in available) continue
            // A disabled provider can be registered too: it starts delivering
            // as soon as the user turns location on.
            try {
                lm.requestLocationUpdates(
                    provider, UPDATE_INTERVAL_MS, 0f, listener, Looper.getMainLooper()
                )
                registeredProviders.add(provider)
            } catch (_: SecurityException) {
                // GPS needs precise access before Android 12; others may work.
            } catch (_: IllegalArgumentException) {
                // The provider disappeared.
            }
        }
    }

    private fun createLocationListener() = object : LocationListener {
        override fun onLocationChanged(location: Location) {
            if (!isBetterThanCurrent(location)) return
            latestLocation = location
            emitFrame()
        }

        // These three have no default implementation before Android 11. Leaving
        // them out crashes with AbstractMethodError when location is toggled.
        override fun onProviderEnabled(provider: String) {
            emitStatus()
        }

        override fun onProviderDisabled(provider: String) {
            emitStatus()
        }

        @Deprecated("Deprecated in Java")
        override fun onStatusChanged(provider: String?, status: Int, extras: Bundle?) {
        }
    }

    private fun registerGnssStatus(lm: LocationManager) {
        if (gnssCallback != null) return
        val callback = object : GnssStatus.Callback() {
            override fun onSatelliteStatusChanged(status: GnssStatus) {
                latestGnssStatus = status
                emitFrame()
            }

            override fun onStopped() {
                latestGnssStatus = null
                emitFrame()
            }
        }
        try {
            if (lm.registerGnssStatusCallback(callback, mainHandler)) {
                gnssCallback = callback
            }
        } catch (_: Exception) {
            // Precise access was revoked or the device has no GNSS receiver.
        }
    }

    /** NMEA is only used for the geoid height, to derive height above sea level. */
    private fun registerNmea(lm: LocationManager) {
        if (nmeaListener != null) return
        val listener = OnNmeaMessageListener { message, _ -> parseGeoidSeparation(message) }
        try {
            if (lm.addNmeaListener(listener, mainHandler)) nmeaListener = listener
        } catch (_: Exception) {
            // Sea level height stays unavailable.
        }
    }

    private fun parseGeoidSeparation(message: String?) {
        if (message == null || message.length < 6 || !message.startsWith("GGA", 3)) return
        val separation = message.split(',').getOrNull(11)?.toDoubleOrNull() ?: return
        // Receivers without a geoid model send exactly 0.
        if (separation != 0.0 && separation in -120.0..100.0) geoidSeparation = separation
    }

    private fun stopListening() {
        val lm = locationManager
        locationListener?.let {
            try { lm?.removeUpdates(it) } catch (_: Exception) {}
        }
        gnssCallback?.let {
            try { lm?.unregisterGnssStatusCallback(it) } catch (_: Exception) {}
        }
        nmeaListener?.let {
            try { lm?.removeNmeaListener(it) } catch (_: Exception) {}
        }
        locationListener = null
        gnssCallback = null
        nmeaListener = null
        registeredProviders.clear()
        latestLocation = null
        latestGnssStatus = null
        geoidSeparation = null
    }

    // ── Position selection ────────────────────────────────────────────────────

    private fun ageMillis(location: Location): Long =
        ((SystemClock.elapsedRealtimeNanos() - location.elapsedRealtimeNanos) / 1_000_000L)
            .coerceAtLeast(0L)

    /**
     * Network and fused fixes would make the position jump around while GPS is
     * tracking, so they are only used when there is no recent GPS fix.
     */
    private fun isBetterThanCurrent(candidate: Location): Boolean {
        val current = latestLocation ?: return true
        if (candidate.provider == LocationManager.GPS_PROVIDER) return true
        if (ageMillis(current) > FRESH_FIX_MS) return true
        if (current.provider == LocationManager.GPS_PROVIDER) return false
        return !current.hasAccuracy() ||
            (candidate.hasAccuracy() && candidate.accuracy <= current.accuracy * 1.5f)
    }

    private fun lastKnownLocation(): Location? {
        val lm = locationManager ?: return null
        if (!hasLocationPermission()) return null
        return lm.allProviders
            .mapNotNull { provider ->
                try { lm.getLastKnownLocation(provider) } catch (_: Exception) { null }
            }
            .maxByOrNull { it.elapsedRealtimeNanos }
    }

    // ── Emission ──────────────────────────────────────────────────────────────

    /** Tells Dart whether data can arrive at all, and returns the same. */
    private fun emitStatus(): Boolean {
        val sink = eventSink ?: return false
        val lm = locationManager
        val status = when {
            !hasLocationPermission() -> "permissionDenied"
            lm == null -> "noProvider"
            !LocationManagerCompat.isLocationEnabled(lm) -> "locationDisabled"
            registeredProviders.isEmpty() -> "noProvider"
            else -> "ok"
        }
        isAvailable = status == "ok"
        if (!isAvailable) {
            // Do not keep showing old values as live data.
            latestLocation = null
            latestGnssStatus = null
        }
        sink.success(mapOf("status" to status))
        return isAvailable
    }

    private fun emitFrame() {
        val sink = eventSink ?: return
        // Callbacks can still arrive after location was switched off. On the
        // Dart side a frame would clear the reason why there is no data.
        if (!isAvailable && !emitStatus()) return
        // Until the first fix this is the last known position; "ageMs" tells
        // how old it is. There may be none at all, for example right after
        // location was switched on. Satellites are reported regardless.
        val location = latestLocation
            ?: lastKnownLocation()?.also { latestLocation = it }
        sink.success(
            mapOf(
                "location" to location?.let { buildLocationMap(it) },
                "gnss" to latestGnssStatus?.let { buildGnssMap(it) }
            )
        )
    }

    private fun buildLocationMap(loc: Location): Map<String, Any?> {
        val map = mutableMapOf<String, Any?>(
            "latitude" to loc.latitude,
            "longitude" to loc.longitude,
            "timestamp" to loc.time,
            "ageMs" to ageMillis(loc),
            "source" to when (loc.provider) {
                LocationManager.GPS_PROVIDER -> "gps"
                LocationManager.NETWORK_PROVIDER -> "network"
                else -> "fused"
            }
        )
        if (loc.hasAltitude()) {
            map["altitude"] = loc.altitude
            mslAltitude(loc)?.let { map["altitudeMsl"] = it }
        }
        if (loc.hasSpeed()) map["speed"] = loc.speed.toDouble()
        if (loc.hasBearing()) map["heading"] = loc.bearing.toDouble()
        if (loc.hasAccuracy()) map["horizontalAccuracy"] = loc.accuracy.toDouble()
        // Some network fixes carry a vertical accuracy without any altitude.
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            loc.hasAltitude() && loc.hasVerticalAccuracy()
        ) {
            map["verticalAccuracy"] = loc.verticalAccuracyMeters.toDouble()
        }
        return map
    }

    private fun mslAltitude(loc: Location): Double? {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE &&
            loc.hasMslAltitude()
        ) {
            return loc.mslAltitudeMeters
        }
        return geoidSeparation?.let { loc.altitude - it }
    }

    private fun buildGnssMap(status: GnssStatus): Map<String, Any?> {
        val n = status.satelliteCount
        val satellites = ArrayList<Map<String, Any?>>(n)
        // Android lists a satellite once per tracked signal; count it once.
        val visible = mutableSetOf<Pair<Int, Int>>()
        val used = mutableSetOf<Pair<Int, Int>>()
        for (i in 0 until n) {
            val identity = status.getConstellationType(i) to status.getSvid(i)
            visible.add(identity)
            if (status.usedInFix(i)) used.add(identity)

            val sat = mutableMapOf<String, Any?>(
                "svid" to status.getSvid(i),
                "constellationType" to status.getConstellationType(i),
                "cn0DbHz" to status.getCn0DbHz(i).toDouble(),
                "azimuthDegrees" to status.getAzimuthDegrees(i).toDouble(),
                "elevationDegrees" to status.getElevationDegrees(i).toDouble(),
                "usedInFix" to status.usedInFix(i),
                "hasAlmanac" to status.hasAlmanacData(i),
                "hasEphemeris" to status.hasEphemerisData(i),
                "hasCn0" to (status.getCn0DbHz(i) > 0)
            )

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
                status.hasCarrierFrequencyHz(i)
            ) {
                sat["carrierFrequencyHz"] = status.getCarrierFrequencyHz(i).toDouble()
            }

            satellites.add(sat)
        }

        // The GPS provider only delivers positions while it has a fix. Some
        // chips never flag satellites as used, so a count of 0 proves nothing.
        val gpsFix = latestLocation?.takeIf {
            it.provider == LocationManager.GPS_PROVIDER && ageMillis(it) < FRESH_FIX_MS
        }
        val fixType = when {
            gpsFix != null && gpsFix.hasAltitude() && (used.isEmpty() || used.size >= 4) ->
                "fix3D"
            gpsFix != null -> "fix2D"
            n > 0 -> "searching"
            else -> "none"
        }

        return mapOf(
            "satellites" to satellites,
            "satellitesVisible" to visible.size,
            "satellitesUsedInFix" to used.size,
            "fixType" to fixType,
            "timestamp" to System.currentTimeMillis()
        )
    }

    // ── Capability detection ──────────────────────────────────────────────────

    private fun buildCapabilities(): Map<String, Any?> {
        val api = Build.VERSION.SDK_INT
        val lm = locationManager
        val hasGps = context.packageManager
            .hasSystemFeature(PackageManager.FEATURE_LOCATION_GPS) ||
            (lm != null && LocationManager.GPS_PROVIDER in lm.allProviders)
        val hasGnssMeasurements = when {
            !hasGps -> false
            api >= Build.VERSION_CODES.S -> lm?.gnssCapabilities?.hasMeasurements() == true
            else -> true
        }
        val hasCarrierFrequency = hasGps && api >= Build.VERSION_CODES.O
        val hasVerticalAccuracy = api >= Build.VERSION_CODES.O

        val level = if (hasGps) "full" else "unavailable"

        return mapOf(
            "isAndroid" to true,
            "isIOS" to false,
            "platformVersion" to "Android ${Build.VERSION.RELEASE} (API $api)",
            "gnssLevel" to level,
            "hasGnssStatus" to true,
            "hasGnssMeasurements" to hasGnssMeasurements,
            "hasCarrierFrequency" to hasCarrierFrequency,
            "hasVerticalAccuracy" to hasVerticalAccuracy,
            "hasSpeed" to true,
            "hasHeading" to true,
            "deviceModel" to "${Build.MANUFACTURER} ${Build.MODEL}",
            "hasFineLocationPermission" to hasFineLocationPermission()
        )
    }

    /** Returns true only when ACCESS_FINE_LOCATION is granted.
     *  GnssStatus.Callback requires fine permission; coarse-only grants will
     *  produce location updates but never satellite-level data. */
    private fun hasFineLocationPermission(): Boolean {
        return ContextCompat.checkSelfPermission(
            context, Manifest.permission.ACCESS_FINE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED
    }

    private fun hasLocationPermission(): Boolean {
        val coarse = ContextCompat.checkSelfPermission(
            context, Manifest.permission.ACCESS_COARSE_LOCATION
        ) == PackageManager.PERMISSION_GRANTED
        // Approximate-only grants still allow network / fused fixes.
        return hasFineLocationPermission() || coarse
    }
}

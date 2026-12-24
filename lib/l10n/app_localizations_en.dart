// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Naviscope';

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navSatellites => 'Satellites';

  @override
  String get navSky => 'Sky';

  @override
  String get navMap => 'Map';

  @override
  String get navDevice => 'Device';

  @override
  String get languageSection => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageTurkish => 'Turkish';

  @override
  String get brandNaviscope => 'NAVISCOPE';

  @override
  String get stateLoading => 'LOADING';

  @override
  String get stateError => 'ERROR';

  @override
  String get positionLabel => 'POSITION';

  @override
  String get latLabel => 'LAT';

  @override
  String get lonLabel => 'LON';

  @override
  String get dashAltitude => 'Altitude';

  @override
  String get dashSpeed => 'Speed';

  @override
  String get dashHeading => 'Heading';

  @override
  String get dashAccuracy => 'H. Accuracy';

  @override
  String get dashAltUnitMsl => 'm MSL';

  @override
  String dashAltSublabel(String feet, String vacc) {
    return '$feet ft · V±$vacc m';
  }

  @override
  String dashVertAccLine(String v) {
    return 'V: $v m';
  }

  @override
  String get dashSparkAccuracy => 'H. ACCURACY';

  @override
  String get dashSparkSpeed => 'SPEED';

  @override
  String get dashSparkCn0 => 'AVG CN0';

  @override
  String get iosSatelliteNote =>
      'Satellite telemetry is not available on iOS. See the Satellites tab for details.';

  @override
  String get timestampUtcSuffix => ' UTC';

  @override
  String get locationUnavailableTitle => 'Location Unavailable';

  @override
  String get satellitesSection => 'SATELLITES';

  @override
  String get countVisible => 'visible';

  @override
  String get countUsed => 'used';

  @override
  String get satellitesTitle => 'SATELLITES';

  @override
  String get noGnssData => 'No GNSS data';

  @override
  String get signalStrength => 'SIGNAL STRENGTH';

  @override
  String get scaleZero => '0';

  @override
  String get scaleDash => '—';

  @override
  String get scaleFiftyDbHz => '50 dBHz';

  @override
  String get filterAll => 'All';

  @override
  String get filterUsed => 'Used';

  @override
  String get cn0Unit => 'dBHz';

  @override
  String get azimuthShort => 'Az';

  @override
  String get elevationShort => 'El';

  @override
  String get skyViewTitle => 'SKY VIEW';

  @override
  String skyVisibleCount(int count) {
    return '$count visible';
  }

  @override
  String get skyViewUnavailableTitle => 'Sky View Unavailable';

  @override
  String get skyViewUnavailableBody =>
      'The skyplot requires satellite azimuth and elevation data, which iOS does not provide through public APIs.';

  @override
  String get skyViewUnavailableNote =>
      'Full sky view with satellite positions is available on Android (API 24+).';

  @override
  String get acquiringSatellites => 'Acquiring satellites...';

  @override
  String get elevationMask => 'ELEVATION MASK';

  @override
  String get legend => 'LEGEND';

  @override
  String get legendUsedInFix => 'Used in fix';

  @override
  String get legendNotInFix => 'Not in fix';

  @override
  String get cardinalNorth => 'N';

  @override
  String get cardinalEast => 'E';

  @override
  String get cardinalSouth => 'S';

  @override
  String get cardinalWest => 'W';

  @override
  String get skyplotRing30 => '30°';

  @override
  String get skyplotRing60 => '60°';

  @override
  String get mapHudAltPrefix => 'Alt ';

  @override
  String get mapHudAccSep => '  ';

  @override
  String get mapHudAccPlusMinus => '±';

  @override
  String get mapHudMetersSuffix => ' m';

  @override
  String get deviceTitle => 'DEVICE';

  @override
  String get platformSection => 'PLATFORM';

  @override
  String get rowPlatform => 'Platform';

  @override
  String get rowOsVersion => 'OS Version';

  @override
  String get rowDevice => 'Device';

  @override
  String get valueAndroid => 'Android';

  @override
  String get valueIos => 'iOS';

  @override
  String get capLevelFull => 'FULL GNSS';

  @override
  String get capLevelPartial => 'PARTIAL';

  @override
  String get capLevelIosLimited => 'IOS LIMITED';

  @override
  String get capLevelNoPermission => 'NO PERMISSION';

  @override
  String get capLevelUnavailable => 'UNAVAILABLE';

  @override
  String get platformLimitationsTitle => 'PLATFORM LIMITATIONS';

  @override
  String get capabilitiesSection => 'CAPABILITIES';

  @override
  String get capGnssHardware => 'GNSS Hardware';

  @override
  String get capGnssStatusApi => 'GnssStatus API';

  @override
  String get capSatelliteTelemetry => 'Satellite Telemetry';

  @override
  String get capCarrierFrequency => 'Carrier Frequency';

  @override
  String get capRawMeasurements => 'Raw GNSS Measurements';

  @override
  String get capVerticalAccuracy => 'Vertical Accuracy';

  @override
  String get capSpeed => 'Speed';

  @override
  String get capHeading => 'Heading / Course';

  @override
  String get capNoteIosNotAvailable => 'iOS: not available';

  @override
  String get capNoteAndroidApi24 => 'Android API 24+';

  @override
  String get capNoteIosNotExposed => 'iOS: not exposed';

  @override
  String get capNoteAndroidApi26 => 'Android API 26+';

  @override
  String get capNoteIos10 => 'iOS 10+';

  @override
  String get deviceYes => 'YES';

  @override
  String get deviceNo => 'NO';

  @override
  String get locationPermissionTitle => 'LOCATION PERMISSION';

  @override
  String get locationGrantedPrecise => 'Precise location access granted';

  @override
  String get locationRequired => 'Location permission is required';

  @override
  String get grantButton => 'Grant';

  @override
  String get permScreenTitle => 'Location Access Required';

  @override
  String get permScreenBody =>
      'Naviscope needs precise location access to display live GNSS telemetry, satellite signal data, and your position on the map.';

  @override
  String get permFeatureSatellite => 'GPS satellite data';

  @override
  String get permFeaturePosition => 'Real-time position & altitude';

  @override
  String get permFeatureMotion => 'Speed, heading & accuracy';

  @override
  String get permFeatureMap => 'Map with accuracy visualization';

  @override
  String get permGrantButton => 'Grant Location Access';

  @override
  String get permFooterPrivacy =>
      'Your location is processed on-device and never stored remotely.';

  @override
  String get platformLimitIosSatTitle => 'Satellite Data Unavailable';

  @override
  String get platformLimitIosSatBody =>
      'iOS does not expose satellite-level GNSS telemetry through public APIs. Apple\'s CoreLocation framework provides position, altitude, speed, and heading — but individual satellite identifiers, signal strength, azimuth, elevation, and constellation data are not accessible.';

  @override
  String get platformLimitIosSatNote =>
      'This is an iOS platform limitation, not a Naviscope limitation.\nFull satellite telemetry is available on Android (API 24+).';

  @override
  String get platformLimitAndroidApiTitle => 'GNSS API Not Available';

  @override
  String get platformLimitAndroidApiBody =>
      'This feature requires Android API level 24 (Android 7.0 Nougat) or higher. Your device is running an older Android version that does not support the GnssStatus API.';

  @override
  String get platformLimitAndroidApiNote =>
      'Update your device to Android 7.0+ for full GNSS telemetry.';

  @override
  String get statusGnssLock => 'GNSS LOCK';

  @override
  String get statusAcquiring => 'ACQUIRING SIGNAL';

  @override
  String get statusPermissionRequired => 'PERMISSION REQUIRED';

  @override
  String get statusGnssError => 'GNSS ERROR';

  @override
  String get statusNotSupported => 'NOT SUPPORTED';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get offlineLabel => 'OFFLINE';

  @override
  String get noSatellites => 'No satellites';

  @override
  String satelliteTooltipCn0(String label, String cn0) {
    return '$label\nCN0: $cn0 dBHz';
  }

  @override
  String get constellationsTitle => 'CONSTELLATIONS';

  @override
  String get satCenterLabel => 'SAT';

  @override
  String get fixTypeNone => 'No Fix';

  @override
  String get fixTypeSearching => 'Searching';

  @override
  String get fixType2D => '2D Fix';

  @override
  String get fixType3D => '3D Fix';

  @override
  String get locationSourceGnss => 'GPS';

  @override
  String get locationSourceNetwork => 'Network';

  @override
  String get locationSourceFused => 'Fused';

  @override
  String get locationSourceUnknown => 'Unknown';

  @override
  String get capLimitFull => 'Full GNSS telemetry available.';

  @override
  String get capLimitPartialAndroid =>
      'This device runs Android API < 24. Satellite-level data is unavailable; only basic location is provided.';

  @override
  String get capLimitIos =>
      'iOS does not expose satellite-level GNSS data via public APIs. Position, speed, heading, and accuracy are available.';

  @override
  String get capLimitPermission =>
      'Location permission is required to access GNSS data. Grant permission in Settings.';

  @override
  String get capLimitUnavailable => 'No GNSS hardware detected on this device.';

  @override
  String get constellationGps => 'GPS';

  @override
  String get constellationGlonass => 'GLONASS';

  @override
  String get constellationGalileo => 'Galileo';

  @override
  String get constellationBeidou => 'BeiDou';

  @override
  String get constellationQzss => 'QZSS';

  @override
  String get constellationSbas => 'SBAS';

  @override
  String get constellationUnknown => 'Unknown';

  @override
  String get headingN => 'N';

  @override
  String get headingNE => 'NE';

  @override
  String get headingE => 'E';

  @override
  String get headingSE => 'SE';

  @override
  String get headingS => 'S';

  @override
  String get headingSW => 'SW';

  @override
  String get headingW => 'W';

  @override
  String get headingNW => 'NW';

  @override
  String get qualityScoreLabel => 'SCORE';

  @override
  String get qualityScoreTooltip => 'GNSS quality score (0–100)';

  @override
  String get qualityScoreSuffix => '/100';

  @override
  String get unitMeters => 'm';

  @override
  String get unitKmh => 'km/h';

  @override
  String get unitKnots => 'kn';

  @override
  String get unitDegrees => '°';

  @override
  String get emDash => '—';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingGetStarted => 'Get started';

  @override
  String get onboardingSlide1Title => 'Your live GNSS cockpit';

  @override
  String get onboardingSlide1Body =>
      'Naviscope streams position, altitude, speed, accuracy, and — on supported Android devices — satellite sky plots and signal strength in one instrument-style dashboard.';

  @override
  String get onboardingSlide2Title => 'Sky view & map';

  @override
  String get onboardingSlide2Body =>
      'Browse constellations, CN0 bars, and a live map. Telemetry stays on your device; nothing is uploaded to our servers.';

  @override
  String get onboardingSlide3Title => 'Location access';

  @override
  String get onboardingSlide3Body =>
      'Grant location permission when asked. On Android, choose precise location if you want full satellite data. You can change this anytime in system settings.';

  @override
  String get learnScreenTitle => 'GNSS & positioning';

  @override
  String get learnHubCardTitle => 'GNSS & positioning guide';

  @override
  String get learnHubCardSubtitle =>
      'What GNSS and GPS are, how a fix is computed, accuracy and signals, and how Naviscope maps that to your phone.';

  @override
  String get learnIntroTitle => 'How to read this guide';

  @override
  String get learnIntroBody =>
      'The sections below are independent topics you can open in any order. They summarize how satellite navigation works at a practical level — useful context when you read live numbers in Naviscope. This is educational material, not a substitute for certified avionics or survey equipment.';

  @override
  String get learnSec1Title => 'What is GNSS?';

  @override
  String get learnSec1Body =>
      'GNSS means Global Navigation Satellite System: the family of satellite navigation services that broadcast ranging signals from medium Earth orbit (about 20,000 km) toward users on the ground, at sea, and in the air.\n\nEach constellation is operated by a government or agency: the U.S. GPS, European Galileo, Russian GLONASS, Chinese BeiDou, Japanese QZSS, Indian NavIC (IRNSS), plus regional augmentation systems (SBAS) such as WAAS, EGNOS, or MSAS that improve integrity and accuracy over wide areas.\n\nA GNSS receiver does not “connect to the internet” for a basic fix; it listens to radio signals, decodes navigation data, measures ranges to multiple satellites, and solves a positioning equation on your device.';

  @override
  String get learnSec2Title => 'GPS versus GNSS';

  @override
  String get learnSec2Body =>
      'GPS (officially NAVSTAR GPS) is the United States Space Force–operated constellation. People often say “GPS” when they mean any satellite navigation — technically GPS is only one GNSS.\n\nModern smartphones are multi-GNSS: the chip tracks several constellations at once for more satellites in view, better geometry, and improved availability in urban canyons or under tree cover.\n\nEach satellite transmits on L-band carriers (for example near 1575 MHz for the civil “L1”-class signals). Receivers measure code delay and sometimes carrier phase; Naviscope shows simplified metrics such as CN0 (signal strength) and which satellites are used in the navigation solution where the OS exposes them.';

  @override
  String get learnSec3Title => 'How position is computed';

  @override
  String get learnSec3Body =>
      'Satellites carry very stable atomic clocks. Each navigation message includes the satellite’s orbit (ephemeris), clock corrections, and time stamps. Your receiver compares the received signal time with its own clock to estimate a pseudorange — a distance plus an unknown clock bias shared across all satellites.\n\nWith four or more good pseudoranges, the receiver can solve for latitude, longitude, altitude, and the clock offset (four unknowns). With fewer satellites you may get a 2D fix (if altitude is assumed) or no fix.\n\nGeometry matters: if all visible satellites sit in one part of the sky, dilution of precision (DOP) is poor and horizontal error grows even with strong signals. Spread satellites lower DOP and usually tighten the fix.';

  @override
  String get learnSec4Title => 'Accuracy, CN0, and “used in fix”';

  @override
  String get learnSec4Body =>
      'Horizontal accuracy reported by the OS is a statistical uncertainty (often ~68% confidence for Android’s horizontal accuracy field) — not a hard guarantee. It blends signal quality, geometry, multipath, and internal filtering.\n\nCN0 (carrier-to-noise density ratio, in dBHz) describes how strong the signal is relative to noise. Higher CN0 generally means more robust tracking, but a high CN0 alone does not guarantee a small position error if multipath is present.\n\nMultipath happens when reflections (buildings, vehicles, water) make the same satellite arrive from multiple paths; the receiver may lock the wrong delay. Urban canyons worsen both multipath and geometry.\n\n“Used in fix” marks satellites the navigation filter currently weights in the position solution (when the platform exposes this). Manufacturers may differ in how quickly satellites enter or leave that set.';

  @override
  String get learnSec5Title => 'Altitude, speed, and heading';

  @override
  String get learnSec5Body =>
      'Altitude from GNSS is typically height above a reference ellipsoid (for example WGS84), not necessarily height above mean sea level shown on aviation charts. Geoid separation maps convert between ellipsoid and orthometric heights when you need sea-level-related elevation.\n\nSpeed may come from Doppler on the carrier, from time-differencing consecutive positions, or from fused sensors — different layers on Android and iOS may show slightly different behavior at low speed.\n\nHeading/Course-over-ground is well-defined when you move; when stationary many receivers do not output a meaningful course because direction of travel is undefined. That is why a dashboard may show “—” for heading until you move.';

  @override
  String get learnSec6Title => 'What Naviscope shows on your device';

  @override
  String get learnSec6Body =>
      'Naviscope reads live location and, on supported Android versions, satellite status from the operating system. The exact fields (accuracy, CN0, azimuth/elevation, used-in-fix) depend on your phone model, Android version, chip firmware, and granted permissions.\n\nOn Android, precise (fine) location permission is typically required for rich satellite telemetry. Approximate-only location may still yield a map position while limiting or disabling detailed GNSS views.\n\nApple’s public iOS APIs expose position, altitude, speed, and course through CoreLocation, but not the same per-satellite sky plot data Android’s GnssStatus API provides. That is a platform policy and API limitation, not something individual apps can bypass.';

  @override
  String get learnDisclaimer =>
      'Educational summary only. Do not use Naviscope for safety-of-life navigation decisions.';

  @override
  String get sessionsTitle => 'Recorded sessions';

  @override
  String get sessionEmptyTitle => 'No sessions yet';

  @override
  String get sessionEmptyBody =>
      'Record a session to keep your track together with speed, altitude and signal data. Recordings are stored on this device.';

  @override
  String get sessionLoadFailed => 'The session could not be loaded.';

  @override
  String get sessionListLoadFailed => 'The sessions could not be loaded.';

  @override
  String get sessionRetry => 'Try again';

  @override
  String get sessionInterrupted => 'Interrupted';

  @override
  String get sessionActions => 'More actions';

  @override
  String get sessionRename => 'Rename';

  @override
  String get sessionRenameTitle => 'Rename session';

  @override
  String get sessionNameLabel => 'Session name';

  @override
  String get sessionNameHelper => 'Leave empty to use the date';

  @override
  String get sessionSave => 'Save';

  @override
  String get sessionCancel => 'Cancel';

  @override
  String get sessionDelete => 'Delete';

  @override
  String get sessionDeleteTitle => 'Delete this session?';

  @override
  String get sessionActionFailed => 'The change could not be saved.';

  @override
  String get sessionExport => 'Export';

  @override
  String get sessionExportGpx => 'Export as GPX';

  @override
  String get sessionExportCsv => 'Export as CSV';

  @override
  String get sessionExportFailed => 'The session could not be exported.';

  @override
  String get sessionDistance => 'Distance';

  @override
  String get sessionDuration => 'Duration';

  @override
  String get sessionPoints => 'Points';

  @override
  String get sessionAvgSpeed => 'Avg. speed';

  @override
  String get sessionMaxSpeed => 'Max. speed';

  @override
  String get sessionMinAltitude => 'Min. altitude';

  @override
  String get sessionMaxAltitude => 'Max. altitude';

  @override
  String get sessionAvgAccuracy => 'Avg. accuracy';

  @override
  String get sessionBestAccuracy => 'Best accuracy';

  @override
  String get sessionAvgCn0 => 'Avg. CN0';

  @override
  String get sessionAvgSatellites => 'Avg. satellites used';

  @override
  String get sessionAltitudeMsl => 'Altitude is measured from mean sea level.';

  @override
  String get sessionAltitudeEllipsoid =>
      'Altitude is measured from the WGS84 ellipsoid, not from sea level.';

  @override
  String get sessionChartSpeed => 'Speed (km/h)';

  @override
  String get sessionChartAltitude => 'Altitude (m)';

  @override
  String get sessionChartAccuracy => 'Horizontal accuracy (m)';

  @override
  String get sessionChartNoData => 'Not enough data for a chart';

  @override
  String get sessionMapExpand => 'Open full map';

  @override
  String get sessionUnitKm => 'km';

  @override
  String get sessionUnitDbHz => 'dB-Hz';

  @override
  String get recordStart => 'Start recording';

  @override
  String get recordStop => 'Stop recording';

  @override
  String get recordInProgress => 'Recording';

  @override
  String get recordWaitingForPosition => 'Waiting for a valid position';

  @override
  String get recordForegroundNote =>
      'Recording pauses while the app is in the background.';

  @override
  String get recordStarted =>
      'Recording started. It pauses while the app is in the background.';

  @override
  String get recordSaved => 'Session saved';

  @override
  String get recordNothingRecorded =>
      'No valid position was received, so nothing was saved.';

  @override
  String get recordStartFailed =>
      'Recording could not start. Check the free storage space.';

  @override
  String get recordWriteFailed =>
      'Recording stopped because the storage could not be written.';

  @override
  String sessionDeleteBody(String name) {
    return '“$name” will be permanently removed from this device.';
  }

  @override
  String sessionPointCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String recordElapsedSemantics(String elapsed) {
    return 'Stop recording, $elapsed elapsed';
  }
}

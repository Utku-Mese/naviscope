import 'location_sample.dart';
import 'gnss_snapshot.dart';

/// One update from the receiver. Position and satellites arrive independently:
/// satellites are usually heard well before the first position is known.
class TelemetryFrame {
  /// Null while the device has no position at all, not even an old one.
  final LocationSample? location;

  /// Null while no satellite data is available.
  final GnssSnapshot? gnss;
  final DateTime receivedAt;

  /// How old the position was when this frame was built, measured with the
  /// device's monotonic clock. Null when the platform does not report it.
  /// Frames repeat the last position while only satellite data changes.
  final Duration? locationAge;

  /// True for an old position, e.g. the last known one shown before the first
  /// fix. It must not be presented or recorded as live.
  bool get isPositionStale =>
      locationAge != null && locationAge! > const Duration(seconds: 10);

  const TelemetryFrame({
    this.location,
    this.gnss,
    required this.receivedAt,
    this.locationAge,
  });

  factory TelemetryFrame.fromMap(Map<String, dynamic> map) {
    final rawLocation = map['location'];
    final locationMap = rawLocation == null
        ? null
        : Map<String, dynamic>.from(rawLocation as Map);
    GnssSnapshot? gnss;
    if (map['gnss'] != null) {
      try {
        gnss = GnssSnapshot.fromMap(
          Map<String, dynamic>.from(map['gnss'] as Map),
        );
      } catch (_) {
        // Bad satellite payload must not kill the whole telemetry stream.
        gnss = null;
      }
    }

    final ageMs = locationMap?['ageMs'];
    return TelemetryFrame(
      location:
          locationMap == null ? null : LocationSample.fromMap(locationMap),
      gnss: gnss,
      receivedAt: DateTime.now(),
      locationAge: ageMs is num && ageMs >= 0
          ? Duration(milliseconds: ageMs.toInt())
          : null,
    );
  }
}

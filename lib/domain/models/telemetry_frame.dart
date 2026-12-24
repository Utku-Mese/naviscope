import 'location_sample.dart';
import 'gnss_snapshot.dart';

class TelemetryFrame {
  final LocationSample location;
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
    required this.location,
    this.gnss,
    required this.receivedAt,
    this.locationAge,
  });

  factory TelemetryFrame.fromMap(Map<String, dynamic> map) {
    final locationMap =
        Map<String, dynamic>.from(map['location'] as Map);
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

    final ageMs = locationMap['ageMs'];
    return TelemetryFrame(
      location: LocationSample.fromMap(locationMap),
      gnss: gnss,
      receivedAt: DateTime.now(),
      locationAge: ageMs is num && ageMs >= 0
          ? Duration(milliseconds: ageMs.toInt())
          : null,
    );
  }
}

import 'location_sample.dart';
import 'telemetry_frame.dart';

/// One recorded position together with the signal data at that moment.
class TrackPoint {
  final DateTime time;
  final double latitude;
  final double longitude;

  /// Metres above the WGS84 ellipsoid.
  final double? altitude;

  /// Metres above mean sea level.
  final double? altitudeMsl;

  /// Metres per second.
  final double? speed;
  final double? course;
  final double? horizontalAccuracy;
  final double? verticalAccuracy;
  final double? averageCn0;
  final int? satellitesUsed;
  final int? satellitesVisible;
  final double? hdop;

  const TrackPoint({
    required this.time,
    required this.latitude,
    required this.longitude,
    this.altitude,
    this.altitudeMsl,
    this.speed,
    this.course,
    this.horizontalAccuracy,
    this.verticalAccuracy,
    this.averageCn0,
    this.satellitesUsed,
    this.satellitesVisible,
    this.hdop,
  });

  /// Positions less accurate than this are not worth recording.
  static const maxHorizontalAccuracy = 100.0;

  double? get speedKmh => speed == null ? null : speed! * 3.6;

  double? altitudeIn({required bool msl}) => msl ? altitudeMsl : altitude;

  /// Returns null when the frame has no valid, current position.
  static TrackPoint? fromFrame(TelemetryFrame frame) {
    final loc = frame.location;
    if (loc == null || frame.isPositionStale || !_isValidPosition(loc)) {
      return null;
    }
    final gnss = frame.gnss;
    return TrackPoint(
      time: loc.timestamp.toUtc(),
      latitude: loc.latitude,
      longitude: loc.longitude,
      altitude: loc.altitude,
      altitudeMsl: loc.altitudeMsl,
      speed: loc.speed,
      course: loc.heading,
      horizontalAccuracy: loc.horizontalAccuracy,
      verticalAccuracy: loc.verticalAccuracy,
      averageCn0: gnss?.averageCn0,
      satellitesUsed: gnss?.satellitesUsedInFix,
      satellitesVisible: gnss?.satellitesVisible,
      hdop: gnss?.dop?.hdop,
    );
  }

  static bool _isValidPosition(LocationSample loc) {
    final accuracy = loc.horizontalAccuracy;
    if (!loc.latitude.isFinite || !loc.longitude.isFinite) return false;
    if (loc.latitude.abs() > 90 || loc.longitude.abs() > 180) return false;
    // Receivers without a fix report exactly 0/0.
    if (loc.latitude == 0 && loc.longitude == 0) return false;
    return accuracy != null &&
        accuracy.isFinite &&
        accuracy > 0 &&
        accuracy <= maxHorizontalAccuracy;
  }
}

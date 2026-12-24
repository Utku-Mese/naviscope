import '../enums/gnss_fix_type.dart';

class LocationSample {
  final double latitude;
  final double longitude;

  /// Height above the WGS84 ellipsoid, as delivered by the platform. This is
  /// not height above sea level; see [altitudeMsl].
  final double? altitude;

  /// Height above mean sea level. Null when the device does not provide it.
  final double? altitudeMsl;
  final double? speed;
  final double? heading;
  final double? horizontalAccuracy;
  final double? verticalAccuracy;
  final DateTime timestamp;
  final LocationSource source;

  const LocationSample({
    required this.latitude,
    required this.longitude,
    this.altitude,
    this.altitudeMsl,
    this.speed,
    this.heading,
    this.horizontalAccuracy,
    this.verticalAccuracy,
    required this.timestamp,
    this.source = LocationSource.gnss,
  });

  LocationSample copyWith({
    double? latitude,
    double? longitude,
    double? altitude,
    double? altitudeMsl,
    double? speed,
    double? heading,
    double? horizontalAccuracy,
    double? verticalAccuracy,
    DateTime? timestamp,
    LocationSource? source,
  }) {
    return LocationSample(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      altitude: altitude ?? this.altitude,
      altitudeMsl: altitudeMsl ?? this.altitudeMsl,
      speed: speed ?? this.speed,
      heading: heading ?? this.heading,
      horizontalAccuracy: horizontalAccuracy ?? this.horizontalAccuracy,
      verticalAccuracy: verticalAccuracy ?? this.verticalAccuracy,
      timestamp: timestamp ?? this.timestamp,
      source: source ?? this.source,
    );
  }

  /// Throws [FormatException] when the position itself is unusable; optional
  /// fields that are missing or invalid become null.
  factory LocationSample.fromMap(Map<String, dynamic> map) {
    final latitude = _finite(map['latitude']);
    final longitude = _finite(map['longitude']);
    if (latitude == null ||
        longitude == null ||
        latitude.abs() > 90 ||
        longitude.abs() > 180) {
      throw const FormatException('Invalid position');
    }
    return LocationSample(
      latitude: latitude,
      longitude: longitude,
      altitude: _finite(map['altitude']),
      altitudeMsl: _finite(map['altitudeMsl']),
      speed: _nonNegative(map['speed']),
      heading: _nonNegative(map['heading']),
      horizontalAccuracy: _nonNegative(map['horizontalAccuracy']),
      verticalAccuracy: _nonNegative(map['verticalAccuracy']),
      timestamp: map['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(
              (map['timestamp'] as num).toInt(),
              isUtc: true,
            )
          : DateTime.now().toUtc(),
      source: _sourceFromString(map['source'] as String? ?? 'unknown'),
    );
  }

  static double? _finite(dynamic value) {
    if (value is! num) return null;
    final d = value.toDouble();
    return d.isFinite ? d : null;
  }

  static double? _nonNegative(dynamic value) {
    final d = _finite(value);
    return d == null || d < 0 ? null : d;
  }

  static LocationSource _sourceFromString(String s) {
    switch (s) {
      case 'gps':
        return LocationSource.gnss;
      case 'network':
        return LocationSource.network;
      case 'fused':
        return LocationSource.fused;
      default:
        return LocationSource.unknown;
    }
  }

  /// Speed in km/h
  double? get speedKmh => speed != null ? speed! * 3.6 : null;

  /// Speed in knots
  double? get speedKnots => speed != null ? speed! * 1.94384 : null;
}

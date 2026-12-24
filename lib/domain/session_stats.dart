import 'dart:math' as math;

import 'geo_math.dart';
import 'models/track_point.dart';

/// Summary numbers of a recorded session.
class SessionStats {
  final int pointCount;
  final double distanceMeters;

  /// Recorded time. Pauses between segments are not included.
  final Duration duration;

  /// Metres per second.
  final double? maxSpeed;
  final double? minAltitude;
  final double? maxAltitude;

  /// Whether the altitudes refer to mean sea level or to the WGS84 ellipsoid.
  final bool altitudeIsMsl;
  final double? averageAccuracy;
  final double? bestAccuracy;
  final double? averageCn0;
  final double? averageSatellitesUsed;

  const SessionStats({
    this.pointCount = 0,
    this.distanceMeters = 0,
    this.duration = Duration.zero,
    this.maxSpeed,
    this.minAltitude,
    this.maxAltitude,
    this.altitudeIsMsl = false,
    this.averageAccuracy,
    this.bestAccuracy,
    this.averageCn0,
    this.averageSatellitesUsed,
  });

  /// Metres per second over the recorded time.
  double? get averageSpeed {
    final seconds = duration.inMilliseconds / 1000;
    return seconds < 1 ? null : distanceMeters / seconds;
  }

  static SessionStats of(Iterable<List<TrackPoint>> segments) {
    final builder = SessionStatsBuilder();
    for (final segment in segments) {
      builder.breakSegment();
      segment.forEach(builder.add);
    }
    return builder.build();
  }

  Map<String, dynamic> toJson() => {
        'points': pointCount,
        'distance': distanceMeters,
        'durationMs': duration.inMilliseconds,
        'maxSpeed': maxSpeed,
        'minAlt': minAltitude,
        'maxAlt': maxAltitude,
        'altMsl': altitudeIsMsl,
        'avgAcc': averageAccuracy,
        'bestAcc': bestAccuracy,
        'avgCn0': averageCn0,
        'avgUsed': averageSatellitesUsed,
      };

  factory SessionStats.fromJson(Map<String, dynamic> json) {
    double? number(String key) => (json[key] as num?)?.toDouble();
    return SessionStats(
      pointCount: json['points'] as int,
      distanceMeters: number('distance')!,
      duration: Duration(milliseconds: json['durationMs'] as int),
      maxSpeed: number('maxSpeed'),
      minAltitude: number('minAlt'),
      maxAltitude: number('maxAlt'),
      altitudeIsMsl: json['altMsl'] as bool,
      averageAccuracy: number('avgAcc'),
      bestAccuracy: number('bestAcc'),
      averageCn0: number('avgCn0'),
      averageSatellitesUsed: number('avgUsed'),
    );
  }
}

/// Builds [SessionStats] point by point, so a running recording can show them.
class SessionStatsBuilder {
  int _count = 0;
  double _distance = 0;
  Duration _duration = Duration.zero;
  TrackPoint? _previous;
  TrackPoint? _anchor;
  double? _maxSpeed;
  final _ellipsoidal = _Range();
  final _msl = _Range();
  final _accuracy = _Range();
  final _cn0 = _Range();
  final _used = _Range();

  double get distanceMeters => _distance;
  int get pointCount => _count;

  /// The next point starts a new segment: neither distance nor time is counted
  /// across the gap.
  void breakSegment() {
    _previous = null;
    _anchor = null;
  }

  void add(TrackPoint p) {
    _count++;
    final previous = _previous;
    if (previous != null && p.time.isAfter(previous.time)) {
      _duration += p.time.difference(previous.time);
    }
    _previous = p;
    _addDistance(p);

    final speed = p.speed;
    if (speed != null) _maxSpeed = math.max(_maxSpeed ?? 0, speed);
    _ellipsoidal.add(p.altitude);
    _msl.add(p.altitudeMsl);
    _accuracy.add(p.horizontalAccuracy);
    _cn0.add(p.averageCn0);
    _used.add(p.satellitesUsed?.toDouble());
  }

  /// A receiver at rest still wanders by a few metres. Distance is therefore
  /// measured from an anchor that only moves once the position has left the
  /// noise around it.
  void _addDistance(TrackPoint p) {
    final anchor = _anchor;
    if (anchor == null) {
      _anchor = p;
      return;
    }
    final step = groundDistanceMeters(
        anchor.latitude, anchor.longitude, p.latitude, p.longitude);
    final noise = ((p.horizontalAccuracy ?? 5.0) * 0.5).clamp(2.0, 15.0);
    if (step >= noise) {
      _distance += step;
      _anchor = p;
    }
  }

  SessionStats build() {
    // Never mix the two height references: use sea level when most points
    // have it, the ellipsoid otherwise.
    final msl = _msl.count > 0 && _msl.count * 2 >= _ellipsoidal.count;
    final altitude = msl ? _msl : _ellipsoidal;
    return SessionStats(
      pointCount: _count,
      distanceMeters: _distance,
      duration: _duration,
      maxSpeed: _maxSpeed,
      minAltitude: altitude.min,
      maxAltitude: altitude.max,
      altitudeIsMsl: msl,
      averageAccuracy: _accuracy.average,
      bestAccuracy: _accuracy.min,
      averageCn0: _cn0.average,
      averageSatellitesUsed: _used.average,
    );
  }
}

class _Range {
  int count = 0;
  double _sum = 0;
  double? min;
  double? max;

  double? get average => count == 0 ? null : _sum / count;

  void add(double? value) {
    if (value == null || !value.isFinite) return;
    count++;
    _sum += value;
    min = min == null ? value : math.min(min!, value);
    max = max == null ? value : math.max(max!, value);
  }
}

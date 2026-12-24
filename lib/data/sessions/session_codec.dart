import 'dart:convert';

import '../../domain/models/recorded_session.dart';
import '../../domain/models/track_point.dart';
import '../../domain/session_stats.dart';

/// Text format of a session file, one JSON value per line:
///
///     {"v":1,"start":1766650000000}   header
///     [t,lat,lon,alt,msl,...]         point
///     {"break":true}                  recording was paused here
///     {"name":"Evening walk"}         rename, the last one wins
///     {"end":1766653600000}           regular stop
///
/// Lines are only ever appended. If the app dies while writing, at most the
/// last line is damaged and the reader skips it.
class SessionCodec {
  SessionCodec._();

  static String header(DateTime startedAt) =>
      jsonEncode({'v': 1, 'start': startedAt.millisecondsSinceEpoch});

  static String segmentBreak() => '{"break":true}';

  static String name(String? name) => jsonEncode({'name': name});

  static String end(DateTime at) =>
      jsonEncode({'end': at.millisecondsSinceEpoch});

  static String point(TrackPoint p) => jsonEncode([
        p.time.millisecondsSinceEpoch,
        _round(p.latitude, 7),
        _round(p.longitude, 7),
        _round(p.altitude, 2),
        _round(p.altitudeMsl, 2),
        _round(p.speed, 2),
        _round(p.course, 1),
        _round(p.horizontalAccuracy, 2),
        _round(p.verticalAccuracy, 2),
        _round(p.averageCn0, 1),
        p.satellitesUsed,
        p.satellitesVisible,
        _round(p.hdop, 2),
      ]);

  static double? _round(double? value, int digits) =>
      value == null || !value.isFinite
          ? null
          : double.parse(value.toStringAsFixed(digits));

  static RecordedSession decode(String id, List<int> bytes) {
    DateTime? startedAt;
    String? name;
    var ended = false;
    final segments = <List<TrackPoint>>[];
    var current = <TrackPoint>[];

    void closeSegment() {
      if (current.isEmpty) return;
      segments.add(current);
      current = [];
    }

    final text = utf8.decode(bytes, allowMalformed: true);
    for (final line in const LineSplitter().convert(text)) {
      if (line.isEmpty) continue;
      try {
        final value = jsonDecode(line);
        if (value is List) {
          current.add(_decodePoint(value));
        } else if (value is Map) {
          if (value['start'] case final int ms) startedAt = _utc(ms);
          if (value.containsKey('name')) name = value['name'] as String?;
          if (value['break'] == true) closeSegment();
          if (value.containsKey('end')) ended = true;
        }
      } catch (_) {
        // Damaged line, typically the last one before a crash.
      }
    }
    closeSegment();

    return RecordedSession(
      summary: SessionSummary(
        id: id,
        name: name,
        startedAt: startedAt ??
            (segments.isEmpty
                ? DateTime.fromMillisecondsSinceEpoch(0, isUtc: true)
                : segments.first.first.time),
        interrupted: !ended,
        stats: SessionStats.of(segments),
      ),
      segments: segments,
    );
  }

  static DateTime _utc(int ms) =>
      DateTime.fromMillisecondsSinceEpoch(ms, isUtc: true);

  static TrackPoint _decodePoint(List<dynamic> v) {
    double? number(int i) =>
        i < v.length ? (v[i] as num?)?.toDouble() : null;
    int? integer(int i) => i < v.length ? (v[i] as num?)?.toInt() : null;
    return TrackPoint(
      time: _utc(v[0] as int),
      latitude: (v[1] as num).toDouble(),
      longitude: (v[2] as num).toDouble(),
      altitude: number(3),
      altitudeMsl: number(4),
      speed: number(5),
      course: number(6),
      horizontalAccuracy: number(7),
      verticalAccuracy: number(8),
      averageCn0: number(9),
      satellitesUsed: integer(10),
      satellitesVisible: integer(11),
      hdop: number(12),
    );
  }
}

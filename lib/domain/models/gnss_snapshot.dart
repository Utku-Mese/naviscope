import '../dop.dart';
import 'satellite_info.dart';
import '../enums/gnss_fix_type.dart';
import '../enums/gnss_constellation.dart';

class GnssSnapshot {
  final List<SatelliteInfo> satellites;
  final int satellitesVisible;
  final int satellitesUsedInFix;
  final GnssFixType fixType;
  final DateTime timestamp;

  const GnssSnapshot({
    required this.satellites,
    required this.satellitesVisible,
    required this.satellitesUsedInFix,
    required this.fixType,
    required this.timestamp,
  });

  factory GnssSnapshot.fromMap(Map<String, dynamic> map) {
    final sats = <SatelliteInfo>[];
    for (final raw in map['satellites'] as List<dynamic>? ?? const []) {
      try {
        sats.add(SatelliteInfo.fromMap(Map<String, dynamic>.from(raw as Map)));
      } catch (_) {
        // One malformed entry must not hide the other satellites.
      }
    }
    return GnssSnapshot(
      satellites: sats,
      satellitesVisible: sats.isEmpty
          ? (map['satellitesVisible'] as num?)?.toInt() ?? 0
          : _countUnique(sats),
      satellitesUsedInFix: sats.isEmpty
          ? (map['satellitesUsedInFix'] as num?)?.toInt() ?? 0
          : _countUnique(sats.where((s) => s.usedInFix)),
      fixType: _fixTypeFromString(map['fixType'] as String? ?? 'none'),
      timestamp: map['timestamp'] != null
          ? DateTime.fromMillisecondsSinceEpoch(
              (map['timestamp'] as num).toInt(),
              isUtc: true,
            )
          : DateTime.now().toUtc(),
    );
  }

  /// Counts satellites, not signals: a dual-frequency satellite is one.
  static int _countUnique(Iterable<SatelliteInfo> sats) =>
      sats.map((s) => s.identity).toSet().length;

  static GnssFixType _fixTypeFromString(String s) {
    switch (s) {
      case 'fix3D':
        return GnssFixType.fix3D;
      case 'fix2D':
        return GnssFixType.fix2D;
      case 'searching':
        return GnssFixType.searching;
      default:
        return GnssFixType.none;
    }
  }

  /// Satellites grouped by constellation.
  Map<GnssConstellation, List<SatelliteInfo>> get byConstellation {
    final result = <GnssConstellation, List<SatelliteInfo>>{};
    for (final sat in satellites) {
      result.putIfAbsent(sat.constellation, () => []).add(sat);
    }
    return result;
  }

  /// Average CN0 of everything received, whether it is part of a fix or not.
  double? get averageVisibleCn0 {
    final heard = [
      for (final s in satellites)
        if (s.hasCn0) s.cn0DbHz,
    ];
    if (heard.isEmpty) return null;
    return heard.reduce((a, b) => a + b) / heard.length;
  }

  /// Average CN0 of satellites used in fix.
  double? get averageCn0 {
    final used = satellites.where((s) => s.usedInFix && s.hasCn0).toList();
    if (used.isEmpty) return null;
    return used.map((s) => s.cn0DbHz).reduce((a, b) => a + b) / used.length;
  }

  /// Dilution of precision of the satellites used in the fix, or null when
  /// the platform reports fewer than four of them.
  DopValues? get dop => DopValues.fromSatellites(satellites);

  /// Composite quality score 0–100, zero without a fix.
  ///
  /// Satellite count (30), signal strength (30), geometry (20), fix type (20).
  int get qualityScore {
    if (!fixType.hasFix) return 0;
    // Saturates at 12 satellites.
    final satScore = (satellitesUsedInFix / 12.0).clamp(0.0, 1.0) * 30;
    // 15 dB-Hz is barely trackable, 40 dB-Hz is a strong open-sky average.
    final cn0Score =
        (((averageCn0 ?? 0) - 15.0) / 25.0).clamp(0.0, 1.0) * 30;
    // PDOP 1.5 or better earns everything, 6 or worse nothing.
    final pdop = dop?.pdop;
    final geometryScore =
        pdop == null ? 0.0 : ((6.0 - pdop) / 4.5).clamp(0.0, 1.0) * 20;
    final fixScore = fixType == GnssFixType.fix3D ? 20.0 : 10.0;
    return (satScore + cn0Score + geometryScore + fixScore)
        .round()
        .clamp(0, 100);
  }
}

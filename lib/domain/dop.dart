import 'dart:math' as math;

import 'models/satellite_info.dart';

/// Dilution of precision: how much satellite geometry alone amplifies ranging
/// errors. 1 is ideal, above roughly 5 is poor.
class DopValues {
  final double hdop;
  final double vdop;
  final double pdop;

  const DopValues({required this.hdop, required this.vdop, required this.pdop});

  /// Beyond this the geometry is effectively degenerate and a number would
  /// only mislead.
  static const _maxUsefulPdop = 100.0;

  /// Computes DOP from the azimuth/elevation of satellites used in the fix.
  ///
  /// Uses the classic four-unknown model (east, north, up, receiver clock),
  /// the same convention as the DOP fields in NMEA. A satellite tracked on two
  /// frequencies counts once because the second signal adds no geometry.
  /// Returns null when fewer than four usable satellites are known.
  static DopValues? fromSatellites(Iterable<SatelliteInfo> satellites) {
    final seen = <String>{};
    final normal = List.generate(4, (_) => List.filled(4, 0.0));
    var count = 0;

    for (final sat in satellites) {
      if (!sat.usedInFix || !sat.hasSkyPosition) continue;
      if (!seen.add(sat.identity)) continue;
      final el = sat.elevationDegrees * math.pi / 180;
      final az = sat.azimuthDegrees * math.pi / 180;
      final row = [
        math.cos(el) * math.sin(az),
        math.cos(el) * math.cos(az),
        math.sin(el),
        1.0,
      ];
      for (var i = 0; i < 4; i++) {
        for (var j = 0; j < 4; j++) {
          normal[i][j] += row[i] * row[j];
        }
      }
      count++;
    }
    if (count < 4) return null;

    final diagonal = _inverseDiagonal(normal);
    if (diagonal == null) return null;
    final horizontal = diagonal[0] + diagonal[1];
    final vertical = diagonal[2];
    if (horizontal <= 0 || vertical <= 0) return null;
    final pdop = math.sqrt(horizontal + vertical);
    if (!pdop.isFinite || pdop > _maxUsefulPdop) return null;
    return DopValues(
      hdop: math.sqrt(horizontal),
      vdop: math.sqrt(vertical),
      pdop: pdop,
    );
  }

  /// Diagonal of the inverse of a 4×4 matrix (Gauss–Jordan, partial pivoting).
  static List<double>? _inverseDiagonal(List<List<double>> m) {
    final a = [
      for (var i = 0; i < 4; i++)
        [...m[i], for (var j = 0; j < 4; j++) i == j ? 1.0 : 0.0],
    ];
    for (var col = 0; col < 4; col++) {
      var pivot = col;
      for (var r = col + 1; r < 4; r++) {
        if (a[r][col].abs() > a[pivot][col].abs()) pivot = r;
      }
      if (a[pivot][col].abs() < 1e-9) return null;
      final swap = a[col];
      a[col] = a[pivot];
      a[pivot] = swap;
      final p = a[col][col];
      for (var c = 0; c < 8; c++) {
        a[col][c] /= p;
      }
      for (var r = 0; r < 4; r++) {
        if (r == col) continue;
        final f = a[r][col];
        for (var c = 0; c < 8; c++) {
          a[r][c] -= f * a[col][c];
        }
      }
    }
    return [for (var i = 0; i < 4; i++) a[i][4 + i]];
  }
}

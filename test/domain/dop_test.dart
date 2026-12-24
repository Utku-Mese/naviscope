import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/dop.dart';
import 'package:naviscope/domain/enums/gnss_constellation.dart';
import 'package:naviscope/domain/models/satellite_info.dart';

SatelliteInfo sat(int svid, double az, double el,
        {bool used = true,
        GnssConstellation constellation = GnssConstellation.gps}) =>
    SatelliteInfo(
      svid: svid,
      constellation: constellation,
      cn0DbHz: 40,
      azimuthDegrees: az,
      elevationDegrees: el,
      usedInFix: used,
    );

void main() {
  test('one satellite overhead and three on the horizon', () {
    // Analytic solution: HDOP² = 4/3, VDOP² = 4/3.
    final dop = DopValues.fromSatellites(
        [sat(1, 0, 90), sat(2, 0.0001, 0), sat(3, 120, 0), sat(4, 240, 0)])!;
    expect(dop.hdop, closeTo(math.sqrt(4 / 3), 1e-4));
    expect(dop.vdop, closeTo(math.sqrt(4 / 3), 1e-4));
    expect(dop.pdop, closeTo(math.sqrt(8 / 3), 1e-4));
  });

  test('a wide sky beats a narrow one', () {
    final wide = DopValues.fromSatellites([
      sat(1, 10, 80), sat(2, 45, 20), sat(3, 135, 25), //
      sat(4, 225, 20), sat(5, 315, 25),
    ])!;
    final narrow = DopValues.fromSatellites([
      sat(1, 90, 60), sat(2, 100, 50), sat(3, 110, 65), //
      sat(4, 95, 40), sat(5, 120, 55),
    ])!;
    expect(wide.pdop, lessThan(3));
    expect(narrow.pdop, greaterThan(wide.pdop * 2));
  });

  test('needs four satellites used in the fix', () {
    final three = [sat(1, 0.1, 80), sat(2, 120, 20), sat(3, 240, 20)];
    expect(DopValues.fromSatellites(three), isNull);
    expect(DopValues.fromSatellites([...three, sat(4, 60, 45, used: false)]),
        isNull);
    expect(DopValues.fromSatellites([...three, sat(4, 60, 45)]), isNotNull);
  });

  test('second signal of the same satellite is not a new satellite', () {
    final three = [sat(1, 0.1, 80), sat(2, 120, 20), sat(3, 240, 20)];
    expect(DopValues.fromSatellites([...three, sat(3, 240, 20)]), isNull);
    // Same number, other constellation: a different satellite.
    expect(
        DopValues.fromSatellites([
          ...three,
          sat(3, 60, 45, constellation: GnssConstellation.galileo),
        ]),
        isNotNull);
  });

  test('satellites with unknown position are ignored', () {
    expect(
        DopValues.fromSatellites([
          sat(1, 0.1, 80), sat(2, 120, 20), sat(3, 240, 20), sat(4, 0, 0), //
        ]),
        isNull);
  });

  test('degenerate geometry has no DOP', () {
    // All on one elevation circle: height and clock cannot be separated.
    expect(
        DopValues.fromSatellites([
          sat(1, 10, 45), sat(2, 100, 45), sat(3, 190, 45), sat(4, 280, 45), //
        ]),
        isNull);
  });
}

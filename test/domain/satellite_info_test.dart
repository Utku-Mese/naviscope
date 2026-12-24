import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/enums/gnss_constellation.dart';
import 'package:naviscope/domain/models/satellite_info.dart';

String? band(GnssConstellation constellation, double? mhz) => SatelliteInfo(
      svid: 1,
      constellation: constellation,
      cn0DbHz: 40,
      azimuthDegrees: 10,
      elevationDegrees: 10,
      carrierFrequencyHz: mhz == null ? null : mhz * 1e6,
      usedInFix: true,
    ).carrierBandLabel;

void main() {
  test('the same frequency is named by constellation', () {
    expect(band(GnssConstellation.gps, 1575.42), 'L1');
    expect(band(GnssConstellation.qzss, 1575.42), 'L1');
    expect(band(GnssConstellation.sbas, 1575.42), 'L1');
    expect(band(GnssConstellation.galileo, 1575.42), 'E1');
    expect(band(GnssConstellation.beidou, 1575.42), 'B1C');

    expect(band(GnssConstellation.gps, 1176.45), 'L5');
    expect(band(GnssConstellation.galileo, 1176.45), 'E5a');
    expect(band(GnssConstellation.beidou, 1176.45), 'B2a');
  });

  test('constellation specific bands', () {
    expect(band(GnssConstellation.gps, 1227.60), 'L2');
    expect(band(GnssConstellation.beidou, 1561.098), 'B1I');
    expect(band(GnssConstellation.beidou, 1207.14), 'B2b');
    expect(band(GnssConstellation.beidou, 1268.52), 'B3I');
    expect(band(GnssConstellation.galileo, 1207.14), 'E5b');
    expect(band(GnssConstellation.galileo, 1191.795), 'E5');
    expect(band(GnssConstellation.galileo, 1278.75), 'E6');
    expect(band(GnssConstellation.qzss, 1278.75), 'L6');
  });

  test('all GLONASS FDMA channels are covered', () {
    for (var k = -7; k <= 6; k++) {
      expect(band(GnssConstellation.glonass, 1602 + k * 0.5625), 'G1');
      expect(band(GnssConstellation.glonass, 1246 + k * 0.4375), 'G2');
    }
  });

  test('unrecognised or missing carriers', () {
    expect(band(GnssConstellation.gps, 1561.098), '1561.1 MHz');
    expect(band(GnssConstellation.unknown, 1176.45), '1176.5 MHz');
    expect(band(GnssConstellation.gps, null), isNull);
  });

  test('fromMap reads the native payload', () {
    final s = SatelliteInfo.fromMap({
      'svid': 12,
      'constellationType': 6,
      'cn0DbHz': 37.5,
      'azimuthDegrees': 120.0,
      'elevationDegrees': 45.0,
      'carrierFrequencyHz': 1575420032.0,
      'usedInFix': true,
      'hasAlmanac': 1,
      'hasEphemeris': 'true',
      'hasCn0': true,
    });
    expect(s.constellation, GnssConstellation.galileo);
    expect(s.carrierBandLabel, 'E1');
    expect(s.hasAlmanac, isTrue);
    expect(s.hasEphemeris, isTrue);
    expect(s.svidLabel, 'GAL-12');
  });

  test('fromMap tolerates missing and non-finite values', () {
    final s = SatelliteInfo.fromMap(
        {'svid': 3, 'cn0DbHz': double.nan, 'carrierFrequencyHz': 0.0});
    expect(s.constellation, GnssConstellation.unknown);
    expect(s.cn0DbHz, 0);
    expect(s.hasCn0, isFalse);
    expect(s.carrierFrequencyHz, isNull);
    expect(s.usedInFix, isFalse);
    expect(s.hasSkyPosition, isFalse);
  });
}

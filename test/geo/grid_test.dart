import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/features/tools/geo/mgrs.dart';
import 'package:naviscope/features/tools/geo/utm.dart';

void main() {
  group('latLonToUtm', () {
    // WGS84 reference values, cross-checked to the millimetre with a separate
    // Redfearn-series calculation.
    const cases = [
      ('Origin', 0.0, 0.0, 31, 'N', 166021.443, 0.0),
      ('1°N 1°E', 1.0, 1.0, 31, 'N', 277438.264, 110597.973),
      ('1°S 1°W', -1.0, -1.0, 30, 'M', 722561.736, 9889402.027),
      ('Eiffel Tower', 48.8583, 2.2945, 31, 'U', 448251.898, 5411943.794),
      ('Sydney Opera House', -33.857, 151.215, 56, 'H', 334873.199, 6252266.092),
      ('White House', 38.8977, -77.0365, 18, 'S', 323394.296, 4307395.634),
      ('Christ the Redeemer', -22.9519, -43.2106, 23, 'K', 683466.254, 7460687.433),
      ('Bergen (32V exception)', 60.39135, 5.3249, 32, 'V', 297508.410, 6700645.296),
    ];

    for (final (name, lat, lon, zone, band, easting, northing) in cases) {
      test(name, () {
        final utm = latLonToUtm(lat, lon)!;
        expect(utm.zone, zone);
        expect(utm.band, band);
        expect(utm.easting, closeTo(easting, 0.001));
        expect(utm.northing, closeTo(northing, 0.001));
      });
    }

    test('hemisphere follows the band', () {
      expect(latLonToUtm(41, 29)!.isNorthern, isTrue);
      expect(latLonToUtm(-34, 151)!.isNorthern, isFalse);
    });

    test('is not defined for the polar caps or invalid input', () {
      expect(latLonToUtm(84.01, 0), isNull);
      expect(latLonToUtm(-80.01, 0), isNull);
      expect(latLonToUtm(double.nan, 0), isNull);
      expect(latLonToUtm(84, 0)!.band, 'X');
      expect(latLonToUtm(-80, 0)!.band, 'C');
    });
  });

  group('utmZone', () {
    test('regular zones', () {
      expect(utmZone(41.0, 28.98), 35); // Istanbul
      expect(utmZone(39.9, 32.85), 36); // Ankara
      expect(utmZone(0, -180), 1);
      expect(utmZone(0, 179.9), 60);
      expect(utmZone(0, 180), 1);
    });

    test('Norway: 32V is widened to 3°E', () {
      expect(utmZone(60, 2.9), 31);
      expect(utmZone(60, 3), 32);
      expect(utmZone(60, 11.9), 32);
      expect(utmZone(60, 12), 33);
      // The rule stops at the edges of band V.
      expect(utmZone(55.9, 5), 31);
      expect(utmZone(64, 5), 31);
    });

    test('Svalbard: 32X, 34X and 36X do not exist', () {
      expect(utmZone(78, 8.9), 31);
      expect(utmZone(78, 9), 33);
      expect(utmZone(78, 20.9), 33);
      expect(utmZone(78, 21), 35);
      expect(utmZone(78, 32.9), 35);
      expect(utmZone(78, 33), 37);
      expect(utmZone(78, 41.9), 37);
      expect(utmZone(78, 42), 38);
      expect(utmZone(78, -1), 30);
      expect(utmZone(71.9, 10), 32);
    });
  });

  group('latLonToMgrs', () {
    final cases = {
      (48.8583, 2.2945): '31U DQ 48251 11943',
      (-33.857, 151.215): '56H LH 34873 52266',
      (38.8977, -77.0365): '18S UJ 23394 07395',
      (-22.9519, -43.2106): '23K PQ 83466 60687',
      (60.39135, 5.3249): '32V KN 97508 00645',
      (0.0, 0.0): '31N AA 66021 00000',
    };
    cases.forEach((position, expected) {
      test(expected, () {
        expect(latLonToMgrs(position.$1, position.$2), expected);
      });
    });

    test('is null outside the UTM range', () {
      expect(latLonToMgrs(89, 0), isNull);
    });

    test('every zone and band yields a well-formed reference', () {
      final pattern = RegExp(r'^\d{1,2}[C-HJ-NP-X] [A-HJ-NP-Z][A-HJ-NP-V] \d{5} \d{5}$');
      for (var lat = -80.0; lat <= 84; lat += 1.7) {
        for (var lon = -180.0; lon < 180; lon += 2.3) {
          expect(latLonToMgrs(lat, lon), matches(pattern), reason: '$lat, $lon');
        }
      }
    });
  });
}

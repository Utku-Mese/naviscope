import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/geo_math.dart';

void main() {
  test('one degree along equator and meridian matches WGS84', () {
    // Reference: 111 319.49 m of longitude, 110 574 m of latitude at 0°.
    expect(groundDistanceMeters(0, 0, 0, 0.01), closeTo(1113.195, 0.01));
    expect(groundDistanceMeters(0, 0, 0.01, 0), closeTo(1105.74, 0.01));
  });

  test('longitude shrinks with latitude', () {
    // cos(60°) on the ellipsoid: 55 800 m per degree.
    expect(groundDistanceMeters(60, 0, 60, 0.01), closeTo(558.0, 0.1));
  });

  test('crossing the antimeridian is a short step', () {
    expect(groundDistanceMeters(0, 179.995, 0, -179.995),
        closeTo(1113.195, 0.01));
  });

  test('long legs fall back to the great circle', () {
    // Istanbul – Ankara, about 350 km.
    expect(groundDistanceMeters(41.0082, 28.9784, 39.9334, 32.8597),
        closeTo(349500, 2500));
  });

  test('identical points and the poles are safe', () {
    expect(groundDistanceMeters(41, 29, 41, 29), 0);
    expect(groundDistanceMeters(90, 0, 90, 120), closeTo(0, 0.001));
  });
}

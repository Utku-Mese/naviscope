import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/features/tools/geo/coordinate_format.dart';

void main() {
  test('decimal degrees', () {
    expect(formatCoordinate(41.0082376, 28.9783589, CoordinateFormat.decimal),
        '41.008238, 28.978359');
    expect(formatDecimalDegrees(-0.0000001), '0.000000');
  });

  test('degrees, minutes, seconds in all hemispheres', () {
    expect(formatCoordinate(41.0082376, 28.9783589, CoordinateFormat.dms),
        '41°00′29.66″N 028°58′42.09″E');
    expect(formatCoordinate(-33.857, -70.5, CoordinateFormat.dms),
        '33°51′25.20″S 070°30′00.00″W');
  });

  test('seconds carry over instead of showing 60', () {
    expect(formatLatitudeDms(40.99999999), '41°00′00.00″N');
    expect(formatLongitudeDms(9.016666), '009°01′00.00″E');
  });

  test('UTM and MGRS', () {
    expect(formatCoordinate(48.8583, 2.2945, CoordinateFormat.utm),
        '31U 448251mE 5411943mN');
    expect(formatCoordinate(48.8583, 2.2945, CoordinateFormat.mgrs),
        '31U DQ 48251 11943');
    expect(formatCoordinate(88, 0, CoordinateFormat.utm), isNull);
    expect(formatCoordinate(88, 0, CoordinateFormat.mgrs), isNull);
  });

  test('parses typed degrees with a dot or a comma', () {
    expect(parseLatitude(' 41.5 '), 41.5);
    expect(parseLatitude('-41,5'), -41.5);
    expect(parseLongitude('180'), 180);
    expect(parseLatitude('90.1'), isNull);
    expect(parseLongitude('-180.5'), isNull);
    expect(parseLatitude(''), isNull);
    expect(parseLatitude('abc'), isNull);
    expect(parseLatitude('NaN'), isNull);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/features/settings/app_settings.dart';
import 'package:naviscope/features/settings/unit_formatter.dart';

void main() {
  const metric = UnitFormatter();
  const imperial = UnitFormatter(system: UnitSystem.imperial);
  const nautical = UnitFormatter(system: UnitSystem.nautical);
  const turkish = UnitFormatter(languageCode: 'tr');

  test('speed', () {
    expect(metric.speed(10).toString(), '36.0 km/h');
    expect(imperial.speed(10).toString(), '22.4 mph');
    expect(nautical.speed(10).toString(), '19.4 kn');
    expect(metric.speed(10, decimals: 0).toString(), '36 km/h');
  });

  test('altitude', () {
    expect(metric.altitude(924.44).toString(), '924.4 m');
    expect(imperial.altitude(100).toString(), '328 ft');
    expect(nautical.altitude(100).toString(), '328 ft');
    expect(metric.altitude(-3.5).toString(), '-3.5 m');
    expect(metric.altitude(-0.01).toString(), '0.0 m');
  });

  test('accuracy drops decimals once they are noise', () {
    expect(metric.accuracy(4.23).toString(), '4.2 m');
    expect(metric.accuracy(99.96).toString(), '100 m');
    expect(metric.accuracy(1500).toString(), '1500 m');
    expect(imperial.accuracy(3).toString(), '9.8 ft');
  });

  test('distance switches unit at a sensible length', () {
    expect(metric.distance(0).toString(), '0 m');
    expect(metric.distance(999.4).toString(), '999 m');
    expect(metric.distance(999.7).toString(), '1.00 km');
    expect(metric.distance(12345).toString(), '12.3 km');
    expect(metric.distance(123456).toString(), '123 km');
    expect(imperial.distance(100).toString(), '328 ft');
    expect(imperial.distance(1609.344).toString(), '1.00 mi');
    expect(nautical.distance(1852 * 5).toString(), '5.00 nmi');
  });

  test('missing and invalid values become a dash', () {
    expect(metric.speed(null).toString(), '—');
    expect(metric.altitude(double.nan).toString(), '—');
    expect(metric.distance(double.infinity).isMissing, isTrue);
    expect(metric.accuracy(null).unit, 'm');
  });

  test('Turkish uses a decimal comma', () {
    expect(turkish.speed(3.47).toString(), '12,5 km/h');
    expect(turkish.distance(1500).toString(), '1,50 km');
  });
}

import 'app_settings.dart';

/// A formatted number and its unit, kept apart so cards can style them
/// differently. [toString] joins them for running text.
class Measurement {
  final String value;
  final String unit;

  const Measurement(this.value, this.unit);

  /// Shown when the phone did not report the quantity.
  static const missingValue = '—';

  bool get isMissing => value == missingValue;

  @override
  String toString() => isMissing ? value : '$value $unit';
}

/// Converts SI input (metres, metres per second) to the chosen unit system.
///
/// Read it from `unitFormatterProvider`, which follows the settings.
class UnitFormatter {
  final UnitSystem system;
  final String languageCode;

  const UnitFormatter({
    this.system = UnitSystem.metric,
    this.languageCode = 'en',
  });

  static const _feetPerMeter = 1 / 0.3048;
  static const _metersPerMile = 1609.344;
  static const _metersPerNauticalMile = 1852.0;

  String get speedUnit => switch (system) {
        UnitSystem.metric => 'km/h',
        UnitSystem.imperial => 'mph',
        UnitSystem.nautical => 'kn',
      };

  /// Unit for altitude and accuracy.
  String get lengthUnit => system == UnitSystem.metric ? 'm' : 'ft';

  /// [metersPerSecond] in [speedUnit], for charts and gauges.
  double speedValue(double metersPerSecond) => switch (system) {
        UnitSystem.metric => metersPerSecond * 3.6,
        UnitSystem.imperial => metersPerSecond * 3600 / _metersPerMile,
        UnitSystem.nautical => metersPerSecond * 3600 / _metersPerNauticalMile,
      };

  /// [meters] in [lengthUnit], for charts.
  double lengthValue(double meters) =>
      system == UnitSystem.metric ? meters : meters * _feetPerMeter;

  Measurement speed(double? metersPerSecond, {int decimals = 1}) {
    if (!_isValid(metersPerSecond)) return _missing(speedUnit);
    return Measurement(
      number(speedValue(metersPerSecond!), decimals: decimals),
      speedUnit,
    );
  }

  Measurement altitude(double? meters) {
    if (!_isValid(meters)) return _missing(lengthUnit);
    return Measurement(
      number(lengthValue(meters!),
          decimals: system == UnitSystem.metric ? 1 : 0),
      lengthUnit,
    );
  }

  /// Accuracy radius. Decimals are dropped from 100 up, where they are noise.
  Measurement accuracy(double? meters) {
    if (!_isValid(meters)) return _missing(lengthUnit);
    final value = lengthValue(meters!);
    return Measurement(
      number(value, decimals: value >= 99.95 ? 0 : 1),
      lengthUnit,
    );
  }

  /// Travelled distance: metres or feet when short, then km, mi or nmi.
  Measurement distance(double? meters) {
    final (longUnit, metersPerLongUnit) = switch (system) {
      UnitSystem.metric => ('km', 1000.0),
      UnitSystem.imperial => ('mi', _metersPerMile),
      UnitSystem.nautical => ('nmi', _metersPerNauticalMile),
    };
    if (!_isValid(meters)) return _missing(longUnit);

    // Rounded first, so 999.7 m reads "1.00 km" and not "1000 m".
    final short = lengthValue(meters!).round();
    final useShort = system == UnitSystem.metric
        ? short < 1000
        : meters < metersPerLongUnit / 10;
    if (useShort) return Measurement(number(short.toDouble()), lengthUnit);

    final long = meters / metersPerLongUnit;
    return Measurement(
      number(long, decimals: long < 9.995 ? 2 : (long < 99.95 ? 1 : 0)),
      longUnit,
    );
  }

  /// A plain number with the decimal separator of the app language.
  String number(double value, {int decimals = 0}) {
    var text = value.toStringAsFixed(decimals);
    if (text.startsWith('-') && double.parse(text) == 0) {
      text = text.substring(1);
    }
    return languageCode == 'tr' ? text.replaceAll('.', ',') : text;
  }

  static bool _isValid(double? value) => value != null && value.isFinite;

  static Measurement _missing(String unit) =>
      Measurement(Measurement.missingValue, unit);
}

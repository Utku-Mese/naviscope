import 'mgrs.dart';
import 'utm.dart';

/// How a position is written out.
enum CoordinateFormat { decimal, dms, utm, mgrs }

/// Text for a position in [format]. Returns null when the format does not
/// cover the position: UTM and MGRS stop at 80°S and 84°N.
///
/// The output always uses a dot as the decimal separator and N/S/E/W letters,
/// so a copied value can be pasted into other apps in any language.
String? formatCoordinate(
  double latitude,
  double longitude,
  CoordinateFormat format,
) {
  switch (format) {
    case CoordinateFormat.decimal:
      return '${formatDecimalDegrees(latitude)}, '
          '${formatDecimalDegrees(longitude)}';
    case CoordinateFormat.dms:
      return '${formatLatitudeDms(latitude)} ${formatLongitudeDms(longitude)}';
    case CoordinateFormat.utm:
      return latLonToUtm(latitude, longitude)?.toString();
    case CoordinateFormat.mgrs:
      return latLonToMgrs(latitude, longitude);
  }
}

/// Six decimals are about 11 cm, already finer than any phone fix.
String formatDecimalDegrees(double value) {
  final text = value.toStringAsFixed(6);
  return text == '-0.000000' ? '0.000000' : text;
}

String formatLatitudeDms(double latitude) =>
    _formatDms(latitude, latitude < 0 ? 'S' : 'N', 2);

String formatLongitudeDms(double longitude) =>
    _formatDms(longitude, longitude < 0 ? 'W' : 'E', 3);

String _formatDms(double value, String hemisphere, int degreeDigits) {
  // Round once, on the smallest unit, so 59.999″ carries into the minutes
  // instead of printing 60.00″.
  final hundredths = (value.abs() * 360000).round();
  final degrees = hundredths ~/ 360000;
  final minutes = hundredths % 360000 ~/ 6000;
  final seconds = (hundredths % 6000) / 100;
  return '${degrees.toString().padLeft(degreeDigits, '0')}°'
      '${minutes.toString().padLeft(2, '0')}′'
      '${seconds.toStringAsFixed(2).padLeft(5, '0')}″$hemisphere';
}

/// Parses a latitude typed by the user; accepts a dot or a comma as the
/// decimal separator. Returns null when the text is not a valid latitude.
double? parseLatitude(String text) => _parseDegrees(text, 90);

/// Parses a longitude typed by the user. See [parseLatitude].
double? parseLongitude(String text) => _parseDegrees(text, 180);

double? _parseDegrees(String text, double limit) {
  final value = double.tryParse(text.trim().replaceAll(',', '.'));
  if (value == null || !value.isFinite || value.abs() > limit) return null;
  return value;
}

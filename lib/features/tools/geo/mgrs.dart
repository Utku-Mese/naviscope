import 'utm.dart';

const _columnLetters = ['ABCDEFGH', 'JKLMNPQR', 'STUVWXYZ'];
const _rowLetters = ['ABCDEFGHJKLMNPQRSTUV', 'FGHJKLMNPQRSTUVABCDE'];

/// Military Grid Reference System string with 1 m precision, for example
/// `35T PF 67121 41438`. Returns null outside the UTM range (the polar caps).
String? latLonToMgrs(double latitude, double longitude) {
  final utm = latLonToUtm(latitude, longitude);
  return utm == null ? null : utmToMgrs(utm);
}

String utmToMgrs(UtmCoordinate utm) {
  // MGRS truncates, it never rounds up into the next square.
  final easting = utm.easting.floor();
  final northing = utm.northing.floor();
  final column = _columnLetters[(utm.zone - 1) % 3][easting ~/ 100000 - 1];
  final row = _rowLetters[(utm.zone - 1) % 2][(northing ~/ 100000) % 20];
  final e = (easting % 100000).toString().padLeft(5, '0');
  final n = (northing % 100000).toString().padLeft(5, '0');
  return '${utm.zone}${utm.band} $column$row $e $n';
}

import 'dart:math' as math;

/// A position in the Universal Transverse Mercator grid (WGS84).
class UtmCoordinate {
  /// Longitudinal zone, 1–60.
  final int zone;

  /// Latitude band letter, C–X without I and O.
  final String band;

  /// Metres, including the 500 km false easting.
  final double easting;

  /// Metres, including the 10,000 km false northing south of the equator.
  final double northing;

  const UtmCoordinate({
    required this.zone,
    required this.band,
    required this.easting,
    required this.northing,
  });

  bool get isNorthern => band.compareTo('N') >= 0;

  /// For example `35T 667121mE 4541438mN`. Metres are truncated, which is the
  /// grid convention: the value names the square that contains the point.
  @override
  String toString() =>
      '$zone$band ${easting.floor()}mE ${northing.floor()}mN';
}

const double _semiMajorAxis = 6378137.0;
const double _flattening = 1 / 298.257223563;
const double _centralScale = 0.9996;
const String _bands = 'CDEFGHJKLMNPQRSTUVWXX';

/// UTM is defined between 80°S and 84°N; the poles use another grid (UPS).
bool isInUtmRange(double latitude) => latitude >= -80 && latitude <= 84;

/// Latitude band letter for a latitude inside the UTM range.
String utmBand(double latitude) => _bands[(latitude / 8 + 10).floor()];

/// UTM zone, including the exceptions for south-west Norway (32V is widened)
/// and Svalbard (zones 32X, 34X and 36X do not exist).
int utmZone(double latitude, double longitude) {
  final lon = _normalizeLongitude(longitude);
  final zone = ((lon + 180) / 6).floor() + 1;
  final band = utmBand(latitude);

  if (band == 'V' && lon >= 3 && lon < 12) return 32;
  if (band == 'X' && lon >= 0 && lon < 42) {
    if (lon < 9) return 31;
    if (lon < 21) return 33;
    if (lon < 33) return 35;
    return 37;
  }
  return zone;
}

/// Projects WGS84 degrees to UTM with a 6th-order Krüger series, accurate to
/// well below a millimetre inside a zone. Returns null outside the UTM range.
UtmCoordinate? latLonToUtm(double latitude, double longitude) {
  if (!latitude.isFinite || !longitude.isFinite) return null;
  if (!isInUtmRange(latitude)) return null;

  final lon = _normalizeLongitude(longitude);
  final zone = utmZone(latitude, lon);
  final centralMeridian = (zone - 1) * 6 - 180 + 3;
  final phi = latitude * math.pi / 180;
  final lambda = (lon - centralMeridian) * math.pi / 180;

  final e = math.sqrt(_flattening * (2 - _flattening));
  final n = _flattening / (2 - _flattening);
  final n2 = n * n, n3 = n2 * n, n4 = n3 * n, n5 = n4 * n, n6 = n5 * n;

  final tau = math.tan(phi);
  final sigma = _sinh(e * _atanh(e * tau / math.sqrt(1 + tau * tau)));
  final tauPrime =
      tau * math.sqrt(1 + sigma * sigma) - sigma * math.sqrt(1 + tau * tau);
  final cosLambda = math.cos(lambda);
  final xiPrime = math.atan2(tauPrime, cosLambda);
  final etaPrime = _asinh(
    math.sin(lambda) / math.sqrt(tauPrime * tauPrime + cosLambda * cosLambda),
  );

  final rectifyingRadius =
      _semiMajorAxis / (1 + n) * (1 + n2 / 4 + n4 / 64 + n6 / 256);
  final alpha = <double>[
    n / 2 -
        2 / 3 * n2 +
        5 / 16 * n3 +
        41 / 180 * n4 -
        127 / 288 * n5 +
        7891 / 37800 * n6,
    13 / 48 * n2 -
        3 / 5 * n3 +
        557 / 1440 * n4 +
        281 / 630 * n5 -
        1983433 / 1935360 * n6,
    61 / 240 * n3 -
        103 / 140 * n4 +
        15061 / 26880 * n5 +
        167603 / 181440 * n6,
    49561 / 161280 * n4 - 179 / 168 * n5 + 6601661 / 7257600 * n6,
    34729 / 80640 * n5 - 3418889 / 1995840 * n6,
    212378941 / 319334400 * n6,
  ];

  var xi = xiPrime;
  var eta = etaPrime;
  for (var j = 1; j <= alpha.length; j++) {
    final a = alpha[j - 1];
    xi += a * math.sin(2 * j * xiPrime) * _cosh(2 * j * etaPrime);
    eta += a * math.cos(2 * j * xiPrime) * _sinh(2 * j * etaPrime);
  }

  final easting = _centralScale * rectifyingRadius * eta + 500000;
  var northing = _centralScale * rectifyingRadius * xi;
  if (latitude < 0) northing += 10000000;

  return UtmCoordinate(
    zone: zone,
    band: utmBand(latitude),
    easting: easting,
    northing: northing,
  );
}

/// Wraps to [-180, 180) so that 180°E and 180°W share zone 1.
double _normalizeLongitude(double longitude) {
  final wrapped = (longitude + 180) % 360;
  return wrapped - 180;
}

double _sinh(double x) => (math.exp(x) - math.exp(-x)) / 2;
double _cosh(double x) => (math.exp(x) + math.exp(-x)) / 2;
double _atanh(double x) => 0.5 * math.log((1 + x) / (1 - x));
double _asinh(double x) {
  final magnitude = math.log(x.abs() + math.sqrt(x * x + 1));
  return x < 0 ? -magnitude : magnitude;
}

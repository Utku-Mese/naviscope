import 'dart:math' as math;

const double _semiMajor = 6378137.0; // WGS84 a
const double _eccentricitySq = 0.00669437999014; // WGS84 e²
const double _meanRadius = 6371008.8;

/// Ground distance in metres between two WGS84 positions.
///
/// Consecutive fixes are metres apart, so the local radii of curvature of the
/// ellipsoid are used (sub-millimetre error at that scale). A spherical
/// haversine takes over for long legs, where it stays within about 0.5 %.
double groundDistanceMeters(
    double lat1, double lon1, double lat2, double lon2) {
  final phi1 = lat1 * math.pi / 180;
  final phi2 = lat2 * math.pi / 180;
  final dPhi = phi2 - phi1;
  var dLon = (lon2 - lon1) % 360.0;
  if (dLon > 180) dLon -= 360;
  final dLambda = dLon * math.pi / 180;

  final sinHalfPhi = math.sin(dPhi / 2);
  final sinHalfLambda = math.sin(dLambda / 2);
  final a = sinHalfPhi * sinHalfPhi +
      math.cos(phi1) * math.cos(phi2) * sinHalfLambda * sinHalfLambda;
  final spherical =
      2 * _meanRadius * math.asin(math.sqrt(a.clamp(0.0, 1.0).toDouble()));

  final midPhi = (phi1 + phi2) / 2;
  if (spherical > 10000 || midPhi.abs() > 89 * math.pi / 180) return spherical;

  final sinMid = math.sin(midPhi);
  final w = 1 - _eccentricitySq * sinMid * sinMid;
  final primeVertical = _semiMajor / math.sqrt(w);
  final meridional = primeVertical * (1 - _eccentricitySq) / w;
  final north = meridional * dPhi;
  final east = primeVertical * math.cos(midPhi) * dLambda;
  return math.sqrt(north * north + east * east);
}

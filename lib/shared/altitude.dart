import '../domain/models/location_sample.dart';

/// The best altitude a sample offers, and what it is measured from.
extension AltitudeReference on LocationSample {
  /// Height above sea level if the phone knows it, else above the ellipsoid.
  double? get bestAltitude => altitudeMsl ?? altitude;

  /// "MSL" or "WGS84"; the two can differ by 100 metres. The same in every
  /// language.
  String get altitudeReference => altitudeMsl != null ? 'MSL' : 'WGS84';
}

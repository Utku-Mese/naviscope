import '../domain/models/satellite_info.dart';

extension UniqueSatellites on Iterable<SatelliteInfo> {
  /// One entry for each satellite. Android lists a dual-frequency satellite
  /// once per signal; the entry used in the fix is preferred.
  List<SatelliteInfo> get unique {
    final result = <String, SatelliteInfo>{};
    for (final satellite in this) {
      final known = result[satellite.identity];
      if (known == null || (!known.usedInFix && satellite.usedInFix)) {
        result[satellite.identity] = satellite;
      }
    }
    return result.values.toList();
  }
}

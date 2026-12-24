import '../enums/gnss_constellation.dart';

bool _platformBool(dynamic value, {bool fallback = false}) {
  if (value == null) return fallback;
  if (value is bool) return value;
  if (value is int) return value != 0;
  if (value is num) return value != 0;
  final s = value.toString().toLowerCase();
  if (s == 'true' || s == '1') return true;
  if (s == 'false' || s == '0') return false;
  return fallback;
}

class SatelliteInfo {
  final int svid;
  final GnssConstellation constellation;
  final double cn0DbHz;
  final double azimuthDegrees;
  final double elevationDegrees;
  final double? carrierFrequencyHz;
  final bool usedInFix;
  final bool hasAlmanac;
  final bool hasEphemeris;
  final bool hasCn0;

  const SatelliteInfo({
    required this.svid,
    required this.constellation,
    required this.cn0DbHz,
    required this.azimuthDegrees,
    required this.elevationDegrees,
    this.carrierFrequencyHz,
    required this.usedInFix,
    this.hasAlmanac = false,
    this.hasEphemeris = false,
    this.hasCn0 = true,
  });

  factory SatelliteInfo.fromMap(Map<String, dynamic> map) {
    final cn0 = _finite(map['cn0DbHz']) ?? 0;
    final carrier = _finite(map['carrierFrequencyHz']);
    return SatelliteInfo(
      svid: (map['svid'] as num).toInt(),
      constellation: GnssConstellation.fromAndroidType(
          (map['constellationType'] as num?)?.toInt() ?? 0),
      cn0DbHz: cn0,
      azimuthDegrees: _finite(map['azimuthDegrees']) ?? 0,
      elevationDegrees: _finite(map['elevationDegrees']) ?? 0,
      carrierFrequencyHz: carrier != null && carrier > 0 ? carrier : null,
      usedInFix: _platformBool(map['usedInFix']),
      hasAlmanac: _platformBool(map['hasAlmanac']),
      hasEphemeris: _platformBool(map['hasEphemeris']),
      hasCn0: _platformBool(map['hasCn0'], fallback: cn0 > 0),
    );
  }

  static double? _finite(dynamic value) {
    if (value is! num) return null;
    final d = value.toDouble();
    return d.isFinite ? d : null;
  }

  /// Identifies the satellite itself. Android lists a satellite once per
  /// tracked signal, so a dual-frequency satellite appears twice in a snapshot.
  String get identity => '${constellation.name}:$svid';

  /// Android reports azimuth and elevation as exactly 0/0 while the satellite
  /// position is still unknown.
  bool get hasSkyPosition =>
      elevationDegrees >= 0 && !(azimuthDegrees == 0 && elevationDegrees == 0);

  /// Signal strength normalized to 0.0–1.0 (based on 0–50 dBHz range).
  double get signalStrength => (cn0DbHz / 50.0).clamp(0.0, 1.0);

  /// Human-readable carrier band label if frequency is known.
  ///
  /// Band names depend on the constellation: 1575.42 MHz is L1 for GPS, E1 for
  /// Galileo and B1C for BeiDou. Unrecognised carriers show the frequency.
  String? get carrierBandLabel {
    final hz = carrierFrequencyHz;
    if (hz == null) return null;
    final mhz = hz / 1e6;
    bool near(double center) => (mhz - center).abs() <= 1.0;

    final String? band = switch (constellation) {
      GnssConstellation.gps || GnssConstellation.qzss => near(1575.42)
          ? 'L1'
          : near(1227.60)
              ? 'L2'
              : near(1176.45)
                  ? 'L5'
                  : constellation == GnssConstellation.qzss && near(1278.75)
                      ? 'L6'
                      : null,
      GnssConstellation.sbas => near(1575.42)
          ? 'L1'
          : near(1176.45)
              ? 'L5'
              : null,
      // G1 and G2 are FDMA: every satellite has its own channel in the range.
      GnssConstellation.glonass => mhz >= 1597 && mhz <= 1607
          ? 'G1'
          : mhz >= 1242 && mhz <= 1249.5
              ? 'G2'
              : near(1202.025)
                  ? 'G3'
                  : null,
      GnssConstellation.galileo => near(1575.42)
          ? 'E1'
          : near(1176.45)
              ? 'E5a'
              : near(1207.14)
                  ? 'E5b'
                  : near(1191.795)
                      ? 'E5'
                      : near(1278.75)
                          ? 'E6'
                          : null,
      GnssConstellation.beidou => near(1561.098)
          ? 'B1I'
          : near(1575.42)
              ? 'B1C'
              : near(1176.45)
                  ? 'B2a'
                  : near(1207.14)
                      ? 'B2b'
                      : near(1191.795)
                          ? 'B2'
                          : near(1268.52)
                              ? 'B3I'
                              : null,
      GnssConstellation.unknown => null,
    };
    return band ?? '${mhz.toStringAsFixed(1)} MHz';
  }

  String get svidLabel => '${constellation.shortName}-$svid';
}

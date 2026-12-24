import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/enums/gnss_constellation.dart';
import 'package:naviscope/domain/enums/gnss_fix_type.dart';
import 'package:naviscope/domain/models/gnss_snapshot.dart';
import 'package:naviscope/domain/models/satellite_info.dart';
import 'package:naviscope/domain/models/telemetry_frame.dart';
import 'package:naviscope/domain/models/track_point.dart';

Map<String, dynamic> satellite(int svid, {bool used = true, double mhz = 1575.42}) => {
      'svid': svid,
      'constellationType': 1,
      'cn0DbHz': 40.0,
      'azimuthDegrees': svid * 70.0 % 360,
      'elevationDegrees': 20.0 + svid * 9 % 60,
      'carrierFrequencyHz': mhz * 1e6,
      'usedInFix': used,
    };

void main() {
  final time = DateTime.utc(2026, 5, 4, 3, 2, 1);

  Map<String, dynamic> location([Map<String, dynamic> extra = const {}]) => {
        'latitude': 41.0,
        'longitude': 29,
        'timestamp': time.millisecondsSinceEpoch,
        'source': 'gps',
        ...extra,
      };

  test('parses a complete frame', () {
    final frame = TelemetryFrame.fromMap({
      'location': location({
        'altitude': 120.5,
        'altitudeMsl': 83.0,
        'speed': 2.5,
        'heading': 90.0,
        'horizontalAccuracy': 4.0,
        'ageMs': 250,
      }),
      'gnss': {
        'satellites': [satellite(1), satellite(2, used: false)],
        'satellitesVisible': 2,
        'satellitesUsedInFix': 1,
        'fixType': 'fix3D',
        'timestamp': time.millisecondsSinceEpoch,
      },
    });
    expect(frame.location!.timestamp, time);
    expect(frame.location!.timestamp.isUtc, isTrue);
    expect(frame.location!.longitude, 29.0);
    expect(frame.location!.altitudeMsl, 83.0);
    expect(frame.location!.speedKmh, closeTo(9, 1e-9));
    expect(frame.location!.source, LocationSource.gnss);
    expect(frame.locationAge, const Duration(milliseconds: 250));
    expect(frame.isPositionStale, isFalse);
    expect(frame.gnss!.fixType, GnssFixType.fix3D);
    expect(frame.gnss!.satellitesUsedInFix, 1);
  });

  test('missing optional values stay null, invalid ones too', () {
    final frame = TelemetryFrame.fromMap({
      'location': location(
          {'speed': -1.0, 'altitude': double.nan, 'ageMs': 60000}),
    });
    expect(frame.gnss, isNull);
    expect(frame.location!.speed, isNull);
    expect(frame.location!.altitude, isNull);
    expect(frame.location!.heading, isNull);
    expect(frame.isPositionStale, isTrue);
  });

  test('satellites are kept while there is no position', () {
    for (final map in [
      {'location': null},
      <String, dynamic>{},
    ]) {
      final frame = TelemetryFrame.fromMap({
        ...map,
        'gnss': {
          'satellites': [satellite(1, used: false), satellite(2, used: false)],
          'fixType': 'searching',
        },
      });
      expect(frame.location, isNull);
      expect(frame.locationAge, isNull);
      expect(frame.isPositionStale, isFalse);
      expect(frame.gnss!.satellitesVisible, 2);
      expect(frame.gnss!.averageVisibleCn0, 40);
      expect(frame.gnss!.averageCn0, isNull, reason: 'none is in use');
      expect(frame.gnss!.dop, isNull);
      expect(frame.gnss!.qualityScore, 0);
      expect(TrackPoint.fromFrame(frame), isNull);
    }
  });

  test('a frame can say that satellites are gone, too', () {
    final frame = TelemetryFrame.fromMap({'location': null, 'gnss': null});
    expect(frame.location, isNull);
    expect(frame.gnss, isNull);
  });

  test('an unusable position is rejected', () {
    for (final bad in [
      {'latitude': double.nan},
      {'latitude': 91.0},
      {'longitude': 181.0},
      {'longitude': null},
    ]) {
      expect(() => TelemetryFrame.fromMap({'location': location(bad)}),
          throwsFormatException);
    }
  });

  test('one malformed satellite does not hide the others', () {
    final gnss = GnssSnapshot.fromMap({
      'satellites': [satellite(1), {'svid': null}, 'junk', satellite(2)],
      'fixType': 'fix2D',
    });
    expect(gnss.satellites, hasLength(2));
  });

  test('dual-frequency satellites are counted once', () {
    final gnss = GnssSnapshot.fromMap({
      'satellites': [
        satellite(1),
        satellite(1, mhz: 1176.45),
        satellite(2, used: false),
      ],
      'satellitesVisible': 3,
      'satellitesUsedInFix': 2,
      'fixType': 'fix3D',
    });
    expect(gnss.satellites, hasLength(3));
    expect(gnss.satellitesVisible, 2);
    expect(gnss.satellitesUsedInFix, 1);
  });

  group('qualityScore', () {
    GnssSnapshot snapshot(int count, double cn0, GnssFixType fix) =>
        GnssSnapshot(
          satellites: [
            for (var i = 0; i < count; i++)
              SatelliteInfo(
                svid: i + 1,
                constellation: GnssConstellation.gps,
                cn0DbHz: cn0,
                azimuthDegrees: (i * 137.5) % 360,
                elevationDegrees: 15 + (i * 31) % 70,
                usedInFix: true,
              ),
          ],
          satellitesVisible: count,
          satellitesUsedInFix: count,
          fixType: fix,
          timestamp: time,
        );

    test('is zero without a fix', () {
      expect(snapshot(12, 45, GnssFixType.searching).qualityScore, 0);
      expect(snapshot(12, 45, GnssFixType.none).qualityScore, 0);
    });

    test('is close to 100 under an open sky', () {
      expect(snapshot(14, 42, GnssFixType.fix3D).qualityScore,
          greaterThanOrEqualTo(95));
    });

    test('drops with weak signals and few satellites', () {
      final weak = snapshot(12, 18, GnssFixType.fix3D).qualityScore;
      final few = snapshot(4, 42, GnssFixType.fix3D).qualityScore;
      expect(weak, inInclusiveRange(50, 80));
      expect(few, lessThan(80));
    });

    test('counts only the fix type when no satellite is flagged as used', () {
      final s = GnssSnapshot(
        satellites: const [],
        satellitesVisible: 8,
        satellitesUsedInFix: 0,
        fixType: GnssFixType.fix3D,
        timestamp: time,
      );
      expect(s.qualityScore, 20);
    });
  });
}

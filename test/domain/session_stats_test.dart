import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/chart_series.dart';
import 'package:naviscope/domain/enums/gnss_fix_type.dart';
import 'package:naviscope/domain/models/location_sample.dart';
import 'package:naviscope/domain/models/telemetry_frame.dart';
import 'package:naviscope/domain/models/track_point.dart';
import 'package:naviscope/domain/session_stats.dart';

final t0 = DateTime.utc(2026, 1, 1, 12);

TrackPoint at(int second, double lat, double lon,
        {double? speed,
        double accuracy = 4,
        double? altitude,
        double? msl,
        int? used}) =>
    TrackPoint(
      time: t0.add(Duration(seconds: second)),
      latitude: lat,
      longitude: lon,
      speed: speed,
      horizontalAccuracy: accuracy,
      altitude: altitude,
      altitudeMsl: msl,
      satellitesUsed: used,
    );

void main() {
  test('straight track: distance, duration, speeds', () {
    // 0.0001° of longitude at the equator is 11.132 m.
    final stats = SessionStats.of([
      [for (var i = 0; i <= 10; i++) at(i, 0, i * 0.0001, speed: 10.0 + i)],
    ]);
    expect(stats.pointCount, 11);
    expect(stats.distanceMeters, closeTo(111.32, 0.01));
    expect(stats.duration, const Duration(seconds: 10));
    expect(stats.averageSpeed, closeTo(11.132, 0.01));
    expect(stats.maxSpeed, 20);
  });

  test('jitter of a resting receiver adds almost no distance', () {
    final random = math.Random(7);
    final stats = SessionStats.of([
      [
        for (var i = 0; i < 600; i++)
          at(i, 41 + (random.nextDouble() - 0.5) * 1e-5,
              29 + (random.nextDouble() - 0.5) * 1e-5,
              accuracy: 5),
      ],
    ]);
    expect(stats.distanceMeters, lessThan(5));
  });

  test('slow walking is still measured', () {
    // 0.5 m per second, far below the noise threshold of a single step.
    final stats = SessionStats.of([
      [for (var i = 0; i <= 200; i++) at(i, 0, i * 0.5 / 111319.49)],
    ]);
    expect(stats.distanceMeters, closeTo(100, 2.5));
  });

  test('gaps between segments count neither distance nor time', () {
    final stats = SessionStats.of([
      [at(0, 0, 0), at(10, 0, 0.001)],
      [at(3600, 1, 1), at(3610, 1, 1.001)],
    ]);
    expect(stats.duration, const Duration(seconds: 20));
    expect(stats.distanceMeters, closeTo(111.32 + 111.30, 0.1));
  });

  test('accuracy, satellites and altitude', () {
    final stats = SessionStats.of([
      [
        at(0, 0, 0, accuracy: 3, altitude: 140, msl: 100, used: 8),
        at(1, 0, 0, accuracy: 5, altitude: 150, msl: 110, used: 10),
        at(2, 0, 0, accuracy: 10, altitude: 200),
      ],
    ]);
    expect(stats.averageAccuracy, 6);
    expect(stats.bestAccuracy, 3);
    expect(stats.averageSatellitesUsed, 9);
    // The 200 m ellipsoidal value must not leak into sea level heights.
    expect(stats.altitudeIsMsl, isTrue);
    expect(stats.minAltitude, 100);
    expect(stats.maxAltitude, 110);
  });

  test('empty and single point sessions', () {
    expect(SessionStats.of([]).averageSpeed, isNull);
    final one = SessionStats.of([
      [at(0, 41, 29)]
    ]);
    expect(one.pointCount, 1);
    expect(one.distanceMeters, 0);
    expect(one.averageSpeed, isNull);
    expect(one.minAltitude, isNull);
  });

  test('json round trip', () {
    final stats = SessionStats.of([
      [at(0, 0, 0, speed: 1), at(5, 0, 0.001, speed: 2, altitude: 3)],
    ]);
    expect(SessionStats.fromJson(stats.toJson()).toJson(), stats.toJson());
  });

  group('TrackPoint.fromFrame', () {
    TelemetryFrame frame(
            {double lat = 41, double lon = 29, double? accuracy = 5, Duration? age}) =>
        TelemetryFrame(
          location: LocationSample(
              latitude: lat,
              longitude: lon,
              horizontalAccuracy: accuracy,
              timestamp: t0,
              source: LocationSource.gnss),
          receivedAt: t0,
          locationAge: age,
        );

    test('accepts valid positions only', () {
      expect(TrackPoint.fromFrame(frame()), isNotNull);
      expect(TrackPoint.fromFrame(frame(lat: 0, lon: 0)), isNull);
      expect(TrackPoint.fromFrame(frame(lat: double.nan)), isNull);
      expect(TrackPoint.fromFrame(frame(accuracy: null)), isNull);
      expect(TrackPoint.fromFrame(frame(accuracy: 0)), isNull);
      expect(TrackPoint.fromFrame(frame(accuracy: 500)), isNull);
      expect(TrackPoint.fromFrame(frame(age: const Duration(minutes: 1))),
          isNull);
    });
  });

  group('buildChartSeries', () {
    test('skips pauses and missing values', () {
      final series = buildChartSeries([
        [at(0, 0, 0, speed: 1), at(1, 0, 0), at(2, 0, 0, speed: 3)],
        [at(100, 0, 0, speed: 4), at(101, 0, 0, speed: 5)],
      ], (p) => p.speed);
      expect(series, [
        [(seconds: 0.0, value: 1.0), (seconds: 2.0, value: 3.0)],
        [(seconds: 2.0, value: 4.0), (seconds: 3.0, value: 5.0)],
      ]);
    });

    test('thinning keeps the ends and the peak', () {
      final series = buildChartSeries([
        [
          for (var i = 0; i < 10000; i++)
            at(i, 0, 0, speed: i == 4321 ? 99 : 1.0 + i % 3),
        ],
      ], (p) => p.speed, maxSamples: 200);
      final samples = series.single;
      expect(samples.length, lessThanOrEqualTo(210));
      expect(samples.first.seconds, 0);
      expect(samples.last.seconds, 9999);
      expect(samples.map((s) => s.value).reduce(math.max), 99);
      for (var i = 1; i < samples.length; i++) {
        expect(samples[i].seconds, greaterThan(samples[i - 1].seconds));
      }
    });
  });
}

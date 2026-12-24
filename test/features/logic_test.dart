import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/enums/gnss_constellation.dart';
import 'package:naviscope/domain/models/satellite_info.dart';
import 'package:naviscope/features/tools/speedometer/speed_stats.dart';
import 'package:naviscope/features/tools/speedometer/speedometer_screen.dart';
import 'package:naviscope/l10n/extensions/direction_l10n.dart';
import 'package:naviscope/shared/fix_status.dart';
import 'package:naviscope/shared/localized_upper.dart';
import 'package:naviscope/shared/painters/skyplot_painter.dart';
import 'package:naviscope/shared/unique_satellites.dart';
import 'package:naviscope/shared/widgets/smooth_rotation.dart';

void main() {
  final start = DateTime.utc(2026, 1, 1, 12);
  DateTime at(num seconds) =>
      start.add(Duration(milliseconds: (seconds * 1000).round()));

  group('SpeedStats', () {
    test('has no values before the first reading', () {
      final stats = SpeedStats();
      expect(stats.max, isNull);
      expect(stats.average, isNull);
    });

    test('a single reading is both maximum and average', () {
      final stats = SpeedStats()..add(7, start);
      expect(stats.max, 7);
      expect(stats.average, 7);
    });

    test('weights the average by time, not by number of readings', () {
      final stats = SpeedStats()
        ..add(10, at(0))
        ..add(10, at(8))
        // Two readings close together must not count as much as those 8 s.
        ..add(0, at(8.001))
        ..add(0, at(10));
      expect(stats.max, 10);
      expect(stats.average, closeTo(8, 0.01));
    });

    test('ignores repeated and out-of-order fixes', () {
      final stats = SpeedStats()
        ..add(10, at(5))
        ..add(50, at(5))
        ..add(50, at(1));
      expect(stats.max, 10);
      expect(stats.average, 10);
    });

    test('assumes nothing about the time without signal', () {
      final stats = SpeedStats()
        ..add(10, at(0))
        ..add(10, at(5))
        ..add(30, at(600))
        ..add(30, at(605));
      expect(stats.average, closeTo(20, 1e-9));
    });

    test('ignores invalid readings', () {
      final stats = SpeedStats()
        ..add(double.nan, at(0))
        ..add(-1, at(1))
        ..add(double.infinity, at(2));
      expect(stats.max, isNull);
    });

    test('starts over after a reset without counting the last fix again', () {
      final stats = SpeedStats()
        ..add(40, at(0))
        ..add(40, at(1))
        ..reset()
        ..add(40, at(1));
      expect(stats.max, isNull);
      stats.add(5, at(2));
      expect(stats.max, 5);
      expect(stats.average, 5);
    });
  });

  group('FixFreshness', () {
    test('a position that keeps moving on is current', () {
      final freshness = FixFreshness();
      for (var i = 0; i < 60; i++) {
        freshness.addFrame(fixTime: at(i), receivedAt: at(i));
      }
      expect(freshness.statusAt(at(60)), const FixStatus.current());
    });

    test('a remembered position is stale and shows its real age', () {
      final freshness = FixFreshness()
        ..addFrame(fixTime: at(0), receivedAt: at(3600));
      expect(freshness.statusAt(at(3605)),
          const FixStatus.stale(Duration(seconds: 3605)));
    });

    test('repeating the same fix does not make it current', () {
      final freshness = FixFreshness();
      for (var i = 0; i <= 30; i++) {
        freshness.addFrame(fixTime: at(0), receivedAt: at(i));
      }
      expect(freshness.statusAt(at(30)).isStale, isTrue);
    });

    test('becomes current with the first new fix', () {
      final freshness = FixFreshness()
        ..addFrame(fixTime: at(0), receivedAt: at(3600))
        ..addFrame(fixTime: at(3610), receivedAt: at(3610));
      expect(freshness.statusAt(at(3611)).isStale, isFalse);
    });

    test('uses the age measured by the phone when there is one', () {
      final freshness = FixFreshness()
        ..addFrame(
          fixTime: at(0),
          receivedAt: at(0),
          age: const Duration(seconds: 4),
        );
      expect(freshness.statusAt(at(5)).isStale, isFalse);
      expect(freshness.statusAt(at(7)),
          const FixStatus.stale(Duration(seconds: 11)));
    });

    test('works on a phone whose clock is wrong', () {
      const offset = 7200;
      final freshness = FixFreshness();
      for (var i = 0; i < 5; i++) {
        freshness.addFrame(fixTime: at(i), receivedAt: at(i + offset));
      }
      expect(freshness.statusAt(at(offset + 5)).isStale, isFalse);
    });
  });

  test('upper-cases Turkish text with dotted and dotless i', () {
    expect(upperCaseFor('tr', 'irtifa ışık'), 'İRTİFA IŞIK');
    expect(upperCaseFor('en', 'signal'), 'SIGNAL');
  });

  test('turns the shorter way round', () {
    expect(shortestTurn(359, 1), 2);
    expect(shortestTurn(1, 359), -2);
    expect(shortestTurn(10, 100), 90);
    // The running total is not limited to one turn.
    expect(shortestTurn(725, 0), -5);
  });

  test('picks the nearest compass point', () {
    expect([0, 22, 23, 90, 180, 270, 337, 338, 360, -90]
        .map((d) => compassPoint(d.toDouble())), [0, 0, 1, 2, 4, 6, 7, 0, 0, 6]);
  });

  test('gauge scale always leaves headroom', () {
    expect(gaugeScale(0), 20);
    expect(gaugeScale(19.5), 60);
    expect(gaugeScale(130), 200);
    expect(gaugeScale(1500), greaterThan(1500));
  });

  test('counts a dual-frequency satellite once and prefers the used signal',
      () {
    SatelliteInfo signal(int svid, {bool used = false}) => SatelliteInfo(
          svid: svid,
          constellation: GnssConstellation.gps,
          cn0DbHz: 30,
          azimuthDegrees: 10,
          elevationDegrees: 10,
          usedInFix: used,
        );
    final unique = [signal(1), signal(2), signal(1, used: true)].unique;
    expect(unique.map((s) => (s.svid, s.usedInFix)), [(1, true), (2, false)]);
  });

  test('sky plot puts north up, east right and the zenith in the middle', () {
    void expectOffset(Offset actual, double dx, double dy) {
      expect(actual.dx, closeTo(dx, 1e-9));
      expect(actual.dy, closeTo(dy, 1e-9));
    }

    expectOffset(skyplotOffset(0, 0, 90), 0, -90);
    expectOffset(skyplotOffset(90, 0, 90), 90, 0);
    expectOffset(skyplotOffset(180, 0, 90), 0, 90);
    expectOffset(skyplotOffset(270, 60, 90), -30, 0);
    expectOffset(skyplotOffset(123, 90, 90), 0, 0);
  });
}

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/enums/telemetry_issue.dart';
import 'package:naviscope/domain/models/device_capabilities.dart';
import 'package:naviscope/domain/models/location_sample.dart';
import 'package:naviscope/domain/models/telemetry_frame.dart';
import 'package:naviscope/features/dashboard/widgets/fix_quality_badge.dart';
import 'package:naviscope/features/dashboard/widgets/hero_position_card.dart';
import 'package:naviscope/features/dashboard/widgets/metric_grid.dart';
import 'package:naviscope/features/dashboard/widgets/satellite_summary_strip.dart';
import 'package:naviscope/features/permission/location_access.dart';
import 'package:naviscope/features/satellites/widgets/constellation_filter.dart';
import 'package:naviscope/features/satellites/widgets/satellite_list_item.dart';
import 'package:naviscope/features/sessions/widgets/recording_button.dart';
import 'package:naviscope/features/skyplot/skyplot_screen.dart';
import 'package:naviscope/features/tools/compass/compass_screen.dart';
import 'package:naviscope/shared/widgets/app_card.dart';
import 'package:naviscope/shared/widgets/osm_tile_layer.dart';
import 'package:naviscope/state/providers.dart';

import '../state/fakes.dart';
import '../support/app_harness.dart';

void main() {
  // Before the first test: a font arriving during one counts as an animation.
  setUpAll(loadAppFonts);

  const pages = [
    '/sessions',
    '/tools',
    '/tools/compass',
    '/tools/speedometer',
    '/tools/coordinates',
    '/learn',
    '/device',
    '/settings',
    '/about',
  ];

  // Any overflow or build error fails these tests.
  for (final language in ['en', 'tr']) {
    for (final (name, size) in [
      ('small phone', smallPhone),
      ('landscape', const Size(640, 360)),
    ]) {
      group('$language, $name, large text:', () {
        testWidgets('tabs', (tester) async {
          final app =
              await AppHarness.start(tester, language: language, size: size);
          await app.receiveFrames(6);
          await app.scrollThrough();
          final l10n = app.l10n;
          for (final tab in [
            l10n.navSatellites,
            l10n.navSky,
            l10n.navMap,
            l10n.navMore,
          ]) {
            await app.tapTab(tab);
            await app.receiveFrames();
            if (tab != l10n.navMap) await app.scrollThrough();
          }
          expect(tester.takeException(), isNull);
        });

        testWidgets('pages', (tester) async {
          final app =
              await AppHarness.start(tester, language: language, size: size);
          await app.receiveFrames(2);
          for (final page in pages) {
            await app.open(page);
            await app.receiveFrames(2);
            await app.scrollThrough();
            expect(tester.takeException(), isNull, reason: page);
            await app.systemBack();
          }
        });

        testWidgets('onboarding', (tester) async {
          final app = await AppHarness.start(tester,
              language: language, size: size, onboardingDone: false);
          expect(find.byType(NavigationBar), findsNothing);
          for (var i = 0; i < 6; i++) {
            if (find.byType(NavigationBar).evaluate().isNotEmpty) break;
            await tester.tap(find.byType(FilledButton).last);
            await app.settle();
          }
          expect(find.byType(NavigationBar), findsOneWidget);
        });

        testWidgets('permission and location services', (tester) async {
          final access = FakeLocationAccess();
          final app = await AppHarness.start(tester,
              language: language, size: size, location: access);
          expect(find.text(app.l10n.permScreenTitle), findsOneWidget);
          await app.scrollThrough();

          access.permission = LocationPermissionLevel.precise;
          access.setServicesEnabled(false);
          await app.settle();
          expect(find.text(app.l10n.stateServicesOffTitle), findsOneWidget);
          await app.scrollThrough();
        });
      });
    }
  }

  group('location access', () {
    testWidgets('granting permission opens the dashboard', (tester) async {
      final access = FakeLocationAccess();
      final app = await AppHarness.start(tester, location: access);
      await tester.ensureVisible(find.text(app.l10n.permGrantButton));
      await tester.pump();
      await tester.tap(find.text(app.l10n.permGrantButton));
      await app.settle();
      await app.receiveFrames(2);
      expect(access.calls, ['request']);
      expect(find.text(app.l10n.permScreenTitle), findsNothing);
      expect(find.text('ALTITUDE'), findsWidgets);
    });

    testWidgets('permanently denied leads to the app settings', (tester) async {
      final access = FakeLocationAccess(answer: LocationPermissionLevel.blocked);
      final app = await AppHarness.start(tester, location: access);
      await tester.ensureVisible(find.text(app.l10n.permGrantButton));
      await tester.pump();
      await tester.tap(find.text(app.l10n.permGrantButton));
      await app.settle();
      expect(find.text(app.l10n.permBlockedTitle), findsOneWidget);
      await tester.ensureVisible(find.text(app.l10n.actionOpenSettings));
      await tester.pump();
      await tester.tap(find.text(app.l10n.actionOpenSettings));
      expect(access.calls, ['request', 'appSettings']);
    });

    testWidgets('continues by itself when Location is switched on',
        (tester) async {
      final access = FakeLocationAccess(
        permission: LocationPermissionLevel.precise,
        servicesEnabled: false,
      );
      final app = await AppHarness.start(tester, location: access);
      expect(find.text(app.l10n.stateServicesOffTitle), findsOneWidget);
      access.setServicesEnabled(true);
      await app.settle();
      await app.receiveFrames(2);
      expect(find.text(app.l10n.stateServicesOffTitle), findsNothing);
    });

    testWidgets('approximate location explains the missing satellites',
        (tester) async {
      final access =
          FakeLocationAccess(permission: LocationPermissionLevel.approximate);
      final app = await AppHarness.start(tester, location: access, overrides: [
        telemetryStreamProvider.overrideWith((ref) => const Stream.empty()),
      ]);
      await app.tapTab(app.l10n.navSatellites);
      expect(find.text(app.l10n.statePreciseTitle), findsOneWidget);
    });

    testWidgets('pages that need no location work without it', (tester) async {
      final app =
          await AppHarness.start(tester, location: FakeLocationAccess());
      await app.tapTab(app.l10n.navMore);
      await app.open('/learn');
      expect(find.text(app.l10n.learnHowTitle), findsOneWidget);
      await app.systemBack();
      await app.open('/tools/coordinates');
      await tester.tap(find.text(app.l10n.coordinatesSourceManual));
      await app.settle();
      expect(find.byType(TextField), findsNWidgets(2));
    });
  });

  testWidgets('no satellite receiver is said plainly', (tester) async {
    final app = await AppHarness.start(tester, overrides: [
      deviceCapabilitiesProvider
          .overrideWith((ref) => DeviceCapabilities.fromMap(const {
                'isAndroid': true,
                // What Android really reports on a Wi-Fi-only tablet.
                'gnssLevel': 'unavailable',
                'hasGnssStatus': true,
              })),
    ]);
    await app.tapTab(app.l10n.navSatellites);
    expect(find.text(app.l10n.stateNoGnssTitle), findsOneWidget);
  });

  testWidgets('errors are shown without technical details', (tester) async {
    final app = await AppHarness.start(tester, overrides: [
      telemetryStreamProvider.overrideWith(
          (ref) => Stream.error(PlatformException(code: 'GNSS_FAILURE_42'))),
    ]);
    for (final tab in [
      app.l10n.navDashboard,
      app.l10n.navSatellites,
      app.l10n.navMap,
    ]) {
      await app.tapTab(tab);
      expect(find.text(app.l10n.actionRetry), findsOneWidget, reason: tab);
      expect(find.textContaining('GNSS_FAILURE_42'), findsNothing);
    }
  });

  group('telemetry from the device:', () {
    late FakeRepository device;
    setUp(() => device = FakeRepository());

    Future<AppHarness> start(
      WidgetTester tester, {
      Size size = smallPhone,
      String language = 'en',
    }) =>
        AppHarness.start(tester, size: size, language: language, overrides: [
          telemetryRepositoryProvider.overrideWithValue(device),
          deviceCapabilitiesProvider
              .overrideWith((ref) => DeviceCapabilities.fromMap(const {
                    'isAndroid': true,
                    'gnssLevel': 'full',
                    'hasGnssStatus': true,
                    'hasFineLocationPermission': true,
                  })),
        ], location: FakeLocationAccess(
          permission: LocationPermissionLevel.precise,
        ));

    LocationSample sample({double? msl}) => LocationSample(
          latitude: 41,
          longitude: 29,
          altitude: 137,
          altitudeMsl: msl,
          timestamp: DateTime.now(),
        );

    testWidgets('each issue has its own message and action', (tester) async {
      final app = await start(tester);
      final l10n = app.l10n;
      for (final (issue, title, action) in [
        (
          TelemetryIssue.permissionDenied,
          l10n.permScreenTitle,
          l10n.permGrantButton
        ),
        (
          TelemetryIssue.locationServicesDisabled,
          l10n.stateServicesOffTitle,
          l10n.stateServicesOffAction
        ),
        (
          TelemetryIssue.noProvider,
          l10n.stateNoProviderTitle,
          l10n.stateNoGnssAction
        ),
      ]) {
        device.issueController.add(issue);
        for (final tab in [l10n.navDashboard, l10n.navSatellites, l10n.navMap]) {
          await app.tapTab(tab);
          expect(find.text(title), findsOneWidget, reason: '$issue on $tab');
          expect(find.text(action), findsOneWidget, reason: '$issue on $tab');
        }
        device.issueController.add(null);
        await app.settle();
        expect(find.text(title), findsNothing);
      }
    });

    testWidgets('an issue replaces the last known values', (tester) async {
      final app = await start(tester);
      device.frames.add(
          TelemetryFrame(location: sample(), receivedAt: DateTime.now()));
      await app.settle();
      expect(find.text('ALTITUDE'), findsOneWidget);
      device.issueController.add(TelemetryIssue.locationServicesDisabled);
      await app.settle();
      expect(find.text('ALTITUDE'), findsNothing);
      expect(find.text(app.l10n.stateServicesOffTitle), findsOneWidget);
    });

    testWidgets('says what the altitude is measured from', (tester) async {
      final app = await start(tester);
      device.frames.add(TelemetryFrame(
          location: sample(msl: 100), receivedAt: DateTime.now()));
      await app.settle();
      expect(find.text('100.0'), findsOneWidget);
      expect(find.text(app.l10n.dashAltitudeMslNote), findsOneWidget);
      device.frames.add(
          TelemetryFrame(location: sample(), receivedAt: DateTime.now()));
      await app.settle();
      expect(find.text('137.0'), findsOneWidget);
      expect(find.text(app.l10n.dashAltitudeNote), findsOneWidget);
      await app.tapTab(app.l10n.navMap);
      expect(find.text('Alt 137.0 m WGS84'), findsOneWidget);
    });

    for (final language in ['en', 'tr']) {
      testWidgets('satellites work before the first position ($language)',
          (tester) async {
        final app = await start(tester, language: language);
        final l10n = app.l10n;
        device.frames.add(satelliteFrameAt(0));
        await app.settle();

        // Dashboard: satellites are live, position values are absent.
        expect(find.text(l10n.stateSearchingTitle), findsOneWidget);
        expect(find.text(l10n.staleLabel), findsOneWidget);
        expect(find.text(l10n.liveLabel), findsNothing);
        expect(find.byType(FixQualityBadge), findsOneWidget);
        expect(find.byType(HeroPositionCard), findsNothing);
        expect(find.byType(MetricGrid), findsNothing);
        await tester.scrollUntilVisible(
            find.byType(SatelliteSummaryStrip), 200,
            scrollable: find.byType(Scrollable).hitTestable().first);
        expect(find.text('7'), findsWidgets);
        expect(find.textContaining(l10n.qualityScoreLabel), findsNothing);
        for (var i = 1; i <= 5; i++) {
          device.frames.add(satelliteFrameAt(i * 1000));
          await app.settle();
        }
        await app.scrollThrough();
        expect(find.text(l10n.dashSparkCn0), findsOneWidget);
        expect(find.text(l10n.dashSparkSpeed), findsNothing);
        expect(find.text(l10n.dashSparkAccuracy), findsNothing);

        await app.tapTab(l10n.navSatellites);
        expect(find.text('0 / 7'), findsOneWidget);
        expect(find.text(l10n.dopUnavailable), findsOneWidget);
        await app.scrollThrough();
        expect(find.byType(SatelliteListItem), findsWidgets);

        await app.tapTab(l10n.navSky);
        expect(find.byType(SkyplotScreen), findsOneWidget);
        expect(find.text(l10n.skyVisibleCount(7)), findsOneWidget);

        // Everything that needs a position says that it is waiting.
        Future<void> expectWaiting(String where) async {
          expect(find.text(l10n.stateSearchingTitle), findsOneWidget,
              reason: where);
          expect(find.text(l10n.satellitesUsedOfVisible(0, 7)), findsOneWidget,
              reason: where);
          await app.scrollThrough();
        }

        await app.tapTab(l10n.navMap);
        expect(find.byType(FlutterMap), findsNothing);
        await expectWaiting('map');
        for (final page in ['/tools/speedometer', '/tools/coordinates']) {
          await app.open(page);
          await expectWaiting(page);
          await app.systemBack();
        }
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('the map appears with the position, also a second time',
        (tester) async {
      final app = await start(tester);
      await app.tapTab(app.l10n.navMap);
      for (var i = 0; i < 2; i++) {
        device.frames.add(satelliteFrameAt(0));
        await app.settle();
        expect(find.byType(FlutterMap), findsNothing);
        for (var fix = 0; fix < 2; fix++) {
          device.frames.add(
              TelemetryFrame(location: sample(), receivedAt: DateTime.now()));
          await app.settle();
        }
        expect(find.byType(FlutterMap), findsOneWidget);
        expect(tester.takeException(), isNull);
      }
    });

    testWidgets('satellites disappear when the receiver stops',
        (tester) async {
      final app = await start(tester);
      device.frames.add(satelliteFrameAt(0));
      await app.settle();
      await app.tapTab(app.l10n.navSatellites);
      expect(find.text('0 / 7'), findsOneWidget);
      device.frames
          .add(TelemetryFrame(location: null, receivedAt: DateTime.now()));
      await app.settle();
      expect(find.text('0 / 7'), findsNothing);
      expect(find.text(app.l10n.stateNoSatellitesTitle), findsOneWidget);
    });

    testWidgets('an old position is not presented as live', (tester) async {
      final app = await start(tester);
      device.frames.add(TelemetryFrame(
        location: sample(),
        receivedAt: DateTime.now(),
        locationAge: const Duration(hours: 2),
      ));
      await app.settle();
      expect(find.text(app.l10n.statusStale), findsOneWidget);
      expect(find.text(app.l10n.liveLabel), findsNothing);
    });
  });

  testWidgets('identifies the app to the tile server', (tester) async {
    late TileProvider tiles;
    final app = await AppHarness.start(tester, overrides: [
      tileProviderFactoryProvider
          .overrideWithValue(() => tiles = BlankTiles()),
    ]);
    await app.receiveFrames(2);
    await app.tapTab(app.l10n.navMap);
    expect(tiles.headers['User-Agent'],
        'flutter_map (com.naviscope.naviscope)');
    expect(find.text(app.l10n.mapOfflineMessage), findsNothing);
  });

  testWidgets('shows the dilution of precision', (tester) async {
    final app = await AppHarness.start(tester, size: const Size(400, 1600));
    await app.receiveFrames();
    await app.tapTab(app.l10n.navSatellites);
    for (final name in ['HDOP', 'VDOP', 'PDOP']) {
      expect(find.text(name), findsOneWidget);
    }
  });

  testWidgets('turning the setting off does not end a recording\'s wake lock',
      (tester) async {
    final app = await AppHarness.start(tester, size: const Size(400, 1600));
    await tester.tap(find.byType(RecordingButton));
    await app.settle();
    await app.open('/settings');
    await tester.tap(find.byType(Switch));
    await app.settle();
    await tester.tap(find.byType(Switch));
    await app.settle();
    expect(app.wakelockCalls, isNot(contains(false)));
    await app.systemBack();
    await tester.tap(find.byType(RecordingButton));
    await app.settle();
    expect(app.wakelockCalls.last, isFalse);
  });

  group('back', () {
    testWidgets('returns to the hub from a page, then to the first tab',
        (tester) async {
      final app = await AppHarness.start(tester);
      await app.tapTab(app.l10n.navMore);
      await tester.tap(find.widgetWithText(
          NavigationCard, app.l10n.moreLearnTitle));
      await app.settle();
      expect(find.byType(NavigationBar), findsNothing);
      await app.systemBack();
      NavigationBar bar() => tester.widget(find.byType(NavigationBar));
      expect(bar().selectedIndex, 4);
      await app.systemBack();
      expect(bar().selectedIndex, 0);
    });
  });

  group('map', () {
    testWidgets('keeps working when tiles cannot be loaded', (tester) async {
      final app = await AppHarness.start(tester);
      await app.receiveFrames(2);
      await app.tapTab(app.l10n.navMap);
      await app.receiveFrames(2);
      expect(find.text(app.l10n.mapOfflineMessage), findsOneWidget);
      expect(find.byTooltip(app.l10n.actionRetry), findsOneWidget);
      expect(find.byTooltip(app.l10n.mapFollowing), findsOneWidget);
    });

    testWidgets('credits OpenStreetMap', (tester) async {
      final app = await AppHarness.start(tester);
      await app.receiveFrames(2);
      await app.tapTab(app.l10n.navMap);
      await tester.tap(find.text('© OpenStreetMap contributors'));
      expect(app.openedLinks.single.toString(),
          'https://www.openstreetmap.org/copyright');
    });

    testWidgets('stops following when dragged and resumes on request',
        (tester) async {
      final app = await AppHarness.start(tester);
      await app.receiveFrames(2);
      await app.tapTab(app.l10n.navMap);
      await app.receiveFrames();
      await tester.dragFrom(const Offset(120, 380), const Offset(80, 40));
      await app.settle();
      expect(find.byTooltip(app.l10n.mapRecentre), findsOneWidget);
      await tester.tap(find.byTooltip(app.l10n.mapRecentre));
      await app.settle();
      expect(find.byTooltip(app.l10n.mapFollowing), findsOneWidget);
    });
  });

  group('compass', () {
    testWidgets('shows heading and direction', (tester) async {
      final app = await AppHarness.start(tester, language: 'tr');
      await app.open('/tools/compass');
      expect(find.text('312°'), findsOneWidget);
      expect(find.text('Kuzeybatı'), findsOneWidget);
    });

    testWidgets('explains a missing sensor and can try again', (tester) async {
      final app = await AppHarness.start(tester,
          compass: StreamController<double?>.broadcast().stream);
      await app.open('/tools/compass');
      expect(find.text(app.l10n.compassUnavailableTitle), findsNothing);
      await tester.pump(CompassScreen.sensorTimeout);
      await app.settle();
      expect(find.text(app.l10n.compassUnavailableTitle), findsOneWidget);
      await tester.tap(find.text(app.l10n.actionRetry));
      await app.settle();
      expect(find.text(app.l10n.compassUnavailableTitle), findsNothing);
      await tester.pump(CompassScreen.sensorTimeout);
    });
  });

  group('coordinates', () {
    Future<AppHarness> openManual(WidgetTester tester) async {
      final app = await AppHarness.start(tester,
          language: 'tr', size: const Size(400, 1400));
      await app.open('/tools/coordinates');
      await tester.tap(find.text(app.l10n.coordinatesSourceManual));
      await app.settle();
      return app;
    }

    testWidgets('converts typed values, decimal comma included',
        (tester) async {
      final app = await openManual(tester);
      await tester.enterText(find.byType(TextField).first, '48,8583');
      await tester.enterText(find.byType(TextField).last, '2,2945');
      await tester.pump();
      expect(find.text('31U 448251mE 5411943mN'), findsOneWidget);
      expect(find.text('31U DQ 48251 11943'), findsOneWidget);

      await tester.tap(find.text(app.l10n.coordinatesShareAll));
      await tester.pump();
      expect(app.sharedTexts.single, contains('MGRS: 31U DQ 48251 11943'));
      expect(app.sharedTexts.single.split('\n'), hasLength(4));
    });

    testWidgets('rejects impossible values', (tester) async {
      final app = await openManual(tester);
      await tester.enterText(find.byType(TextField).first, '91');
      await tester.enterText(find.byType(TextField).last, '10');
      await tester.pump();
      expect(find.text(app.l10n.coordinatesLatitudeError), findsOneWidget);
      expect(find.text(app.l10n.coordinatesShareAll), findsNothing);
    });

    testWidgets('says when UTM and MGRS do not cover a position',
        (tester) async {
      final app = await openManual(tester);
      await tester.enterText(find.byType(TextField).first, '89');
      await tester.enterText(find.byType(TextField).last, '10');
      await tester.pump();
      expect(find.text(app.l10n.coordinatesOutOfRange), findsNWidgets(2));
    });

    testWidgets('copies one format', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      });
      final app = await openManual(tester);
      await tester.enterText(find.byType(TextField).first, '-33.8568');
      await tester.enterText(find.byType(TextField).last, '151.2153');
      await tester.pump();
      await tester.tap(find.byTooltip(app.l10n.actionCopy).first);
      await tester.pump();
      expect(copied, '-33.856800, 151.215300');
    });
  });

  group('settings', () {
    testWidgets('units apply to every live screen', (tester) async {
      final app = await AppHarness.start(tester, size: const Size(400, 2400));
      await app.receiveFrames(2);
      await app.open('/settings');
      await tester.tap(find.text(app.l10n.unitsImperial));
      await app.settle();
      await app.systemBack();
      expect(find.textContaining('km/h'), findsNothing);
      expect(find.textContaining('mph'), findsWidgets);
      await app.tapTab(app.l10n.navMap);
      expect(find.textContaining('mph'), findsWidgets);
      expect(find.textContaining('km/h'), findsNothing);
      await app.open('/tools/speedometer');
      await app.receiveFrames();
      expect(find.text('mph'), findsWidgets);
    });

    testWidgets('language changes at once', (tester) async {
      final app = await AppHarness.start(tester, size: const Size(400, 1600));
      await app.open('/settings');
      await tester.tap(find.text('Türkçe'));
      await app.settle();
      expect(find.text(l10nFor('tr').moreSettingsTitle), findsOneWidget);
    });

    testWidgets('keeps the screen on only while enabled', (tester) async {
      final app = await AppHarness.start(tester, size: const Size(400, 1600));
      expect(app.wakelockCalls, isEmpty);
      await app.open('/settings');
      await tester.tap(find.byType(Switch));
      await app.settle();
      await tester.tap(find.byType(Switch));
      await app.settle();
      expect(app.wakelockCalls, [true, false]);
    });
  });

  testWidgets('speedometer reset starts over', (tester) async {
    final app = await AppHarness.start(tester);
    await app.open('/tools/speedometer');
    await app.receiveFrames(3);
    expect(find.text('—'), findsNothing);
    await tester.tap(find.byTooltip(app.l10n.actionReset));
    await tester.pump();
    expect(find.text('—'), findsNWidgets(2));
  });

  testWidgets('about links to the privacy policy and the licences',
      (tester) async {
    final app = await AppHarness.start(tester, size: const Size(400, 1600));
    await app.open('/about');
    await tester.tap(find.text(app.l10n.aboutPrivacyPolicy));
    expect(app.openedLinks.single.toString(),
        'https://naviscope.utkumese.com/privacy');
    await tester.tap(find.text(app.l10n.aboutLicences));
    await app.settle();
    expect(find.byType(LicensePage), findsOneWidget);
  });

  testWidgets('touch targets are large enough and labelled', (tester) async {
    final handle = tester.ensureSemantics();
    final app = await AppHarness.start(tester);
    Future<void> check(String where) async {
      await app.receiveFrames();
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline),
          reason: where);
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline),
          reason: where);
    }

    await check('dashboard');
    for (final tab in [
      app.l10n.navSatellites,
      app.l10n.navSky,
      app.l10n.navMap,
      app.l10n.navMore,
    ]) {
      await app.tapTab(tab);
      await check(tab);
    }
    for (final page in pages) {
      await app.open(page);
      await check(page);
      await app.systemBack();
    }
    handle.dispose();
  });

  testWidgets('a satellite system can be chosen and unchosen', (tester) async {
    final app = await AppHarness.start(tester, size: const Size(400, 3000));
    await app.receiveFrames();
    await app.tapTab(app.l10n.navSatellites);
    final all = find.byType(SatelliteListItem).evaluate().length;
    final chip = find.descendant(
        of: find.byType(ConstellationFilter), matching: find.text('GLO'));
    await tester.tap(chip);
    await app.settle();
    expect(find.byType(SatelliteListItem), findsNWidgets(3));
    await tester.tap(chip);
    await app.settle();
    expect(find.byType(SatelliteListItem), findsNWidgets(all));
  });
}

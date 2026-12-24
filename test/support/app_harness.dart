import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/app/app.dart';
import 'package:naviscope/app/keep_screen_on.dart';
import 'package:naviscope/app/router.dart';
import 'package:naviscope/features/about/about_screen.dart';
import 'package:naviscope/features/permission/location_access.dart';
import 'package:naviscope/features/tools/coordinates/coordinates_screen.dart';
import 'package:naviscope/l10n/app_localizations.dart';
import 'package:naviscope/l10n/app_localizations_en.dart';
import 'package:naviscope/l10n/app_localizations_tr.dart';
import 'package:naviscope/shared/open_link.dart';
import 'package:naviscope/shared/widgets/osm_tile_layer.dart';
import 'package:naviscope/state/providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../state/fakes.dart';

/// The smallest phone the app has to look right on.
const smallPhone = Size(360, 640);

AppLocalizations l10nFor(String languageCode) =>
    languageCode == 'tr' ? AppLocalizationsTr() : AppLocalizationsEn();

/// Runs the real app on the simulated receiver, which the app itself picks on
/// desktop. Records what would have left the app.
class AppHarness {
  final WidgetTester tester;
  final AppLocalizations l10n;
  final openedLinks = <Uri>[];
  final sharedTexts = <String>[];
  final wakelockCalls = <bool>[];

  AppHarness._(this.tester, this.l10n);

  static Future<AppHarness> start(
    WidgetTester tester, {
    String language = 'en',
    Size size = smallPhone,
    double textScale = 1.3,
    EdgeInsets insets = const EdgeInsets.only(top: 24, bottom: 24),
    bool onboardingDone = true,
    Map<String, Object> preferences = const {},
    Stream<double?>? compass,
    LocationAccessService? location,
    List<Override> overrides = const [],
  }) async {
    SharedPreferences.setMockInitialValues({
      'naviscope_locale': language,
      'naviscope_onboarding_completed': onboardingDone,
      ...preferences,
    });
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size
      ..padding = FakeViewPadding(top: insets.top, bottom: insets.bottom)
      ..viewPadding = FakeViewPadding(top: insets.top, bottom: insets.bottom);
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    final harness = AppHarness._(tester, l10nFor(language));
    await tester.pumpWidget(ProviderScope(
      overrides: [
        compassHeadingStreamProvider
            .overrideWith((ref) => compass ?? Stream.value(312.4)),
        linkLauncherProvider.overrideWithValue((uri) async {
          harness.openedLinks.add(uri);
          return true;
        }),
        shareTextProvider
            .overrideWithValue((text) async => harness.sharedTexts.add(text)),
        wakelockProvider.overrideWithValue(({required enable}) async =>
            harness.wakelockCalls.add(enable)),
        tileProviderFactoryProvider.overrideWithValue(OfflineTiles.new),
        // Real file access never completes in widget tests.
        sessionStoreProvider.overrideWithValue(MemoryStore({})),
        recordingProvider.overrideWith(
            (ref) => StubRecorder(ref, RecordingState.idle)),
        appVersionProvider.overrideWith((ref) => '1.0.0 (1)'),
        if (location != null)
          locationAccessServiceProvider.overrideWithValue(location),
        ...overrides,
      ],
      child: const NaviscopeApp(),
    ));
    await harness.settle();
    return harness;
  }

  /// The live indicator never stops animating, so `pumpAndSettle` would hang.
  Future<void> settle() async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  /// Lets the simulated receiver, which ticks once a second, send [count].
  Future<void> receiveFrames([int count = 1]) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pump();
  }

  Future<void> open(String route) async {
    final context = tester.element(find.byType(Scaffold).first);
    ProviderScope.containerOf(context).read(appRouterProvider).push(route);
    await settle();
  }

  Future<void> tapTab(String label) async {
    await tester.tap(find.descendant(
      of: find.byType(NavigationBar),
      matching: find.text(label),
    ));
    await settle();
  }

  /// Drags the page's list to its end, building everything on the way so
  /// that a layout overflow anywhere fails the test.
  Future<void> scrollThrough() async {
    final scrollable = find
        .byWidgetPredicate((w) =>
            w is Scrollable && w.axisDirection == AxisDirection.down)
        .hitTestable();
    if (scrollable.evaluate().isEmpty) return;
    for (var i = 0; i < 12; i++) {
      await tester.drag(scrollable.first, const Offset(0, -350),
          warnIfMissed: false);
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  Future<void> systemBack() async {
    await tester.binding.handlePopRoute();
    await settle();
  }
}

/// A [LocationAccessService] driven by the test.
class FakeLocationAccess implements LocationAccessService {
  LocationPermissionLevel permission;
  bool servicesEnabled;

  /// What the user answers to the next permission question.
  LocationPermissionLevel answer;
  final _servicesChanged = StreamController<void>.broadcast();
  final calls = <String>[];

  FakeLocationAccess({
    this.permission = LocationPermissionLevel.denied,
    this.servicesEnabled = true,
    this.answer = LocationPermissionLevel.precise,
  });

  void setServicesEnabled(bool value) {
    servicesEnabled = value;
    _servicesChanged.add(null);
  }

  @override
  Future<LocationAccess> check() async => LocationAccess(
        permission: permission == LocationPermissionLevel.blocked
            ? LocationPermissionLevel.denied
            : permission,
        servicesEnabled: servicesEnabled,
      );

  @override
  Future<LocationPermissionLevel> requestPermission() async {
    calls.add('request');
    return permission = answer;
  }

  @override
  Stream<void> get servicesChanged => _servicesChanged.stream;

  @override
  Future<void> openAppSettings() async => calls.add('appSettings');

  @override
  Future<void> openLocationSettings() async => calls.add('locationSettings');
}

/// Real fonts instead of the test font, whose square glyphs are about twice
/// as wide as real text. Call from `setUpAll`. 'Inter' is not bundled, so phones show Roboto.
Future<void> loadAppFonts() async {
  Future<void> load(String family, List<String> paths) async {
    final loader = FontLoader(family);
    for (final path in paths) {
      final file = File(path);
      if (!file.existsSync()) return;
      loader.addFont(Future.value(ByteData.sublistView(file.readAsBytesSync())));
    }
    await loader.load();
  }

  final material =
      '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  await load('JetBrainsMono', [
    for (final weight in ['Regular', 'Medium', 'Bold'])
      'assets/fonts/JetBrainsMono-$weight.ttf',
  ]);
  for (final family in ['Inter', 'Roboto']) {
    await load(family, [
      for (final weight in ['Regular', 'Medium', 'Bold'])
        '$material/Roboto-$weight.ttf',
    ]);
  }
  await load('MaterialIcons', ['$material/MaterialIcons-Regular.otf']);
}

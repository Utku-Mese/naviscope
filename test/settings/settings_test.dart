import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/features/settings/app_settings.dart';
import 'package:naviscope/features/settings/settings_notifier.dart';
import 'package:naviscope/features/tools/geo/coordinate_format.dart';
import 'package:naviscope/state/locale_notifier.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();

  ProviderContainer container() {
    final result = ProviderContainer();
    addTearDown(result.dispose);
    return result;
  }

  test('settings survive a restart', () async {
    SharedPreferences.setMockInitialValues({});
    final first = container().read(settingsProvider.notifier);
    await first.setUnitSystem(UnitSystem.nautical);
    await first.setCoordinateFormat(CoordinateFormat.mgrs);
    await first.setKeepScreenOn(true);

    final second = container();
    second.read(settingsProvider);
    await pumpEventQueue();
    final loaded = second.read(settingsProvider);
    expect(loaded.unitSystem, UnitSystem.nautical);
    expect(loaded.coordinateFormat, CoordinateFormat.mgrs);
    expect(loaded.keepScreenOn, isTrue);
    expect(second.read(unitFormatterProvider).speedUnit, 'kn');
  });

  test('unknown stored values fall back to the defaults', () async {
    SharedPreferences.setMockInitialValues({
      'naviscope_unit_system': 'furlongs',
      'naviscope_locale': 'xx',
    });
    final c = container();
    c.read(settingsProvider);
    c.read(languagePreferenceProvider);
    await pumpEventQueue();
    expect(c.read(settingsProvider).unitSystem, UnitSystem.metric);
    expect(c.read(languagePreferenceProvider), LanguagePreference.system);
  });

  group('language', () {
    test('follows the phone until the user chooses', () async {
      SharedPreferences.setMockInitialValues({});
      binding.platformDispatcher.localesTestValue = const [Locale('tr', 'TR')];
      addTearDown(binding.platformDispatcher.clearLocalesTestValue);

      final c = container();
      c.listen(localeProvider, (_, __) {});
      c.read(systemLocalesProvider.notifier).didChangeLocales(
          binding.platformDispatcher.locales);
      expect(c.read(localeProvider), const Locale('tr'));

      await c
          .read(languagePreferenceProvider.notifier)
          .set(LanguagePreference.en);
      expect(c.read(localeProvider), const Locale('en'));

      final restarted = container();
      restarted.read(languagePreferenceProvider);
      await pumpEventQueue();
      expect(restarted.read(localeProvider), const Locale('en'));
    });

    test('picks the first supported phone language, else English', () {
      expect(
          resolveSystemLocale(const [Locale('de'), Locale('tr'), Locale('en')]),
          const Locale('tr'));
      expect(resolveSystemLocale(const [Locale('de')]), const Locale('en'));
      expect(resolveSystemLocale(const []), const Locale('en'));
    });
  });
}

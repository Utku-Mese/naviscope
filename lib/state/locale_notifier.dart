import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _localePrefsKey = 'naviscope_locale';

/// What the user picked. [system] follows the language of the phone.
enum LanguagePreference { system, en, tr }

/// Persists the language choice. Until the user makes one, the app follows
/// the phone.
class LanguagePreferenceNotifier extends StateNotifier<LanguagePreference> {
  LanguagePreferenceNotifier() : super(LanguagePreference.system) {
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_localePrefsKey);
      if (!mounted) return;
      state = LanguagePreference.values.asNameMap()[saved] ?? state;
    } catch (_) {
      // Unreadable storage: keep following the phone.
    }
  }

  Future<void> set(LanguagePreference preference) async {
    state = preference;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localePrefsKey, preference.name);
    } catch (_) {
      // The choice still applies until the app is closed.
    }
  }
}

final languagePreferenceProvider =
    StateNotifierProvider<LanguagePreferenceNotifier, LanguagePreference>(
  (ref) => LanguagePreferenceNotifier(),
);

/// The phone's preferred languages, updated when they change in the system
/// settings while the app is open.
final systemLocalesProvider =
    StateNotifierProvider<SystemLocalesNotifier, List<Locale>>(
  (ref) => SystemLocalesNotifier(),
);

class SystemLocalesNotifier extends StateNotifier<List<Locale>>
    with WidgetsBindingObserver {
  SystemLocalesNotifier() : super(PlatformDispatcher.instance.locales) {
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeLocales(List<Locale>? locales) {
    if (locales != null) state = locales;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

/// The locale the app is shown in. Always one of the supported languages.
final localeProvider = Provider<Locale>((ref) {
  switch (ref.watch(languagePreferenceProvider)) {
    case LanguagePreference.en:
      return const Locale('en');
    case LanguagePreference.tr:
      return const Locale('tr');
    case LanguagePreference.system:
      return resolveSystemLocale(ref.watch(systemLocalesProvider));
  }
});

/// First supported language in the phone's list, otherwise English.
Locale resolveSystemLocale(List<Locale> locales) {
  for (final locale in locales) {
    if (locale.languageCode == 'tr') return const Locale('tr');
    if (locale.languageCode == 'en') return const Locale('en');
  }
  return const Locale('en');
}

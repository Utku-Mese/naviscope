import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../state/locale_notifier.dart';
import '../tools/geo/coordinate_format.dart';
import 'app_settings.dart';
import 'unit_formatter.dart';

const _unitSystemKey = 'naviscope_unit_system';
const _coordinateFormatKey = 'naviscope_coordinate_format';
const _keepScreenOnKey = 'naviscope_keep_screen_on';

class SettingsNotifier extends StateNotifier<AppSettings> {
  SettingsNotifier() : super(const AppSettings()) {
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      state = AppSettings(
        unitSystem:
            UnitSystem.values.asNameMap()[prefs.getString(_unitSystemKey)] ??
                state.unitSystem,
        coordinateFormat: CoordinateFormat.values
                .asNameMap()[prefs.getString(_coordinateFormatKey)] ??
            state.coordinateFormat,
        keepScreenOn: prefs.getBool(_keepScreenOnKey) ?? state.keepScreenOn,
      );
    } catch (_) {
      // Unreadable storage: the defaults stay in effect.
    }
  }

  Future<void> setUnitSystem(UnitSystem value) {
    state = state.copyWith(unitSystem: value);
    return _save((prefs) => prefs.setString(_unitSystemKey, value.name));
  }

  Future<void> setCoordinateFormat(CoordinateFormat value) {
    state = state.copyWith(coordinateFormat: value);
    return _save((prefs) => prefs.setString(_coordinateFormatKey, value.name));
  }

  Future<void> setKeepScreenOn(bool value) {
    state = state.copyWith(keepScreenOn: value);
    return _save((prefs) => prefs.setBool(_keepScreenOnKey, value));
  }

  Future<void> _save(Future<bool> Function(SharedPreferences) write) async {
    try {
      await write(await SharedPreferences.getInstance());
    } catch (_) {
      // The choice still applies until the app is closed.
    }
  }
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, AppSettings>(
  (ref) => SettingsNotifier(),
);

/// Formats every speed, altitude, distance and accuracy shown in the app in
/// the user's units and language.
final unitFormatterProvider = Provider<UnitFormatter>((ref) {
  return UnitFormatter(
    system: ref.watch(settingsProvider.select((s) => s.unitSystem)),
    languageCode: ref.watch(localeProvider).languageCode,
  );
});

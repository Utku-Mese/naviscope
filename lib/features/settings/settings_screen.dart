import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../shared/layout.dart';
import '../../shared/widgets/app_card.dart';
import '../../state/locale_notifier.dart';
import '../tools/coordinates/coordinates_screen.dart' show coordinateFormatName;
import '../tools/geo/coordinate_format.dart';
import 'app_settings.dart';
import 'settings_notifier.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final settings = ref.watch(settingsProvider);
    final notifier = ref.read(settingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.moreSettingsTitle)),
      body: ListView(
        padding: pagePadding(context),
        children: [
          _ChoiceCard<UnitSystem>(
            title: l10n.settingsUnits,
            value: settings.unitSystem,
            onChanged: notifier.setUnitSystem,
            options: [
              (UnitSystem.metric, l10n.unitsMetric, 'km/h, m, km'),
              (UnitSystem.imperial, l10n.unitsImperial, 'mph, ft, mi'),
              (UnitSystem.nautical, l10n.unitsNautical, 'kn, ft, nmi'),
            ],
          ),
          const SizedBox(height: 12),
          _ChoiceCard<CoordinateFormat>(
            title: l10n.settingsCoordinates,
            value: settings.coordinateFormat,
            onChanged: notifier.setCoordinateFormat,
            options: [
              for (final format in CoordinateFormat.values)
                (
                  format,
                  coordinateFormatName(l10n, format),
                  // The Maiden's Tower in Istanbul, as an example.
                  formatCoordinate(41.02111, 29.00417, format),
                ),
            ],
          ),
          const SizedBox(height: 12),
          AppCard(
            title: l10n.settingsScreen,
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: SwitchListTile(
              title: Text(l10n.settingsKeepScreenOn),
              subtitle: Text(l10n.settingsKeepScreenOnNote),
              value: settings.keepScreenOn,
              onChanged: notifier.setKeepScreenOn,
            ),
          ),
          const SizedBox(height: 12),
          _ChoiceCard<LanguagePreference>(
            title: l10n.settingsLanguage,
            value: ref.watch(languagePreferenceProvider),
            onChanged: ref.read(languagePreferenceProvider.notifier).set,
            options: [
              (LanguagePreference.system, l10n.languageSystem, null),
              (LanguagePreference.en, l10n.languageEnglish, null),
              (LanguagePreference.tr, l10n.languageTurkish, null),
            ],
          ),
        ],
      ),
    );
  }
}

/// One setting with a short list of options, each with an optional example.
class _ChoiceCard<T extends Object> extends StatelessWidget {
  final String title;
  final T value;
  final ValueChanged<T> onChanged;
  final List<(T, String, String?)> options;

  const _ChoiceCard({
    required this.title,
    required this.value,
    required this.onChanged,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      title: title,
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: RadioGroup<T>(
        groupValue: value,
        onChanged: (selected) {
          if (selected != null) onChanged(selected);
        },
        child: Column(
          children: [
            for (final (option, label, example) in options)
              RadioListTile<T>(
                value: option,
                title: Text(label),
                subtitle: example == null ? null : Text(example),
                activeColor: AppColors.accentCyan,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              ),
          ],
        ),
      ),
    );
  }
}

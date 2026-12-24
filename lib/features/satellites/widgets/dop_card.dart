import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../domain/dop.dart';
import '../../../shared/widgets/app_card.dart';
import '../../settings/settings_notifier.dart';

/// How well the satellites in use are spread over the sky.
class DopCard extends ConsumerWidget {
  final DopValues? dop;

  const DopCard({super.key, required this.dop});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(unitFormatterProvider);
    final dop = this.dop;

    Widget value(String name, String meaning, double value) => Expanded(
          child: MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppTypography.fieldLabel),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    formatter.number(value, decimals: 1),
                    style: AppTypography.secondaryValue
                        .copyWith(color: _rating(l10n, value).$2),
                  ),
                ),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(meaning, style: AppTypography.caption),
                ),
              ],
            ),
          ),
        );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 12,
            children: [
              Text(l10n.dopTitle, style: AppTypography.fieldLabel),
              if (dop != null)
                Text(
                  _rating(l10n, dop.pdop).$1,
                  style: AppTypography.fieldLabel
                      .copyWith(color: _rating(l10n, dop.pdop).$2),
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (dop == null)
            Text(l10n.dopUnavailable, style: AppTypography.bodySecondary)
          else ...[
            Row(
              children: [
                value('HDOP', l10n.dopHorizontal, dop.hdop),
                const SizedBox(width: 12),
                value('VDOP', l10n.dopVertical, dop.vdop),
                const SizedBox(width: 12),
                value('PDOP', l10n.dopPosition, dop.pdop),
              ],
            ),
            const SizedBox(height: 8),
            Text(l10n.dopHint, style: AppTypography.caption),
          ],
        ],
      ),
    );
  }

  /// The same steps as in the guide.
  static (String, Color) _rating(AppLocalizations l10n, double value) =>
      switch (value) {
        < 2 => (l10n.dopExcellent, AppColors.accentGreen),
        < 5 => (l10n.dopGood, AppColors.accentCyan),
        < 10 => (l10n.dopModerate, AppColors.warningAmber),
        _ => (l10n.dopPoor, AppColors.errorRed),
      };
}

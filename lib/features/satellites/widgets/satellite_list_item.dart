import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../domain/models/satellite_info.dart';
import '../../../shared/widgets/constellation_badge.dart';
import '../../settings/settings_notifier.dart';

class SatelliteListItem extends ConsumerWidget {
  final SatelliteInfo satellite;
  final bool hasCarrierFrequency;

  const SatelliteListItem({
    super.key,
    required this.satellite,
    this.hasCarrierFrequency = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final formatter = ref.watch(unitFormatterProvider);
    final color = satellite.constellation.color;
    final isUsed = satellite.usedInFix;
    final band = hasCarrierFrequency ? satellite.carrierBandLabel : null;

    String angle(double degrees) => satellite.hasSkyPosition
        ? '${degrees.toStringAsFixed(0)}°'
        : l10n.emDash;

    return MergeSemantics(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isUsed ? color.withValues(alpha: 0.3) : AppColors.border,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Column(
          children: [
            Row(
              children: [
                ConstellationBadge(constellation: satellite.constellation),
                const SizedBox(width: 10),
                Text(
                  '${satellite.svid}',
                  style: AppTypography.denseValue
                      .copyWith(fontWeight: FontWeight.w500),
                ),
                if (band != null) ...[
                  const SizedBox(width: 10),
                  _BandLabel(band),
                ],
                const Spacer(),
                Text(
                  satellite.hasCn0
                      ? '${formatter.number(satellite.cn0DbHz, decimals: 1)} ${l10n.cn0Unit}'
                      : l10n.emDash,
                  style: AppTypography.denseValue,
                ),
                const SizedBox(width: 10),
                Icon(
                  isUsed
                      ? Icons.check_circle_outline
                      : Icons.radio_button_unchecked,
                  semanticLabel: isUsed ? l10n.satUsed : l10n.satNotUsed,
                  size: 18,
                  color:
                      isUsed ? AppColors.accentGreen : AppColors.textTertiary,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ExcludeSemantics(
                    child: LinearProgressIndicator(
                      value: satellite.signalStrength,
                      minHeight: 5,
                      borderRadius: BorderRadius.circular(2),
                      backgroundColor: AppColors.border,
                      color: isUsed ? color : color.withValues(alpha: 0.4),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Text(
                  '${l10n.azimuthShort} ${angle(satellite.azimuthDegrees)}'
                  '  ${l10n.elevationShort} ${angle(satellite.elevationDegrees)}',
                  style: AppTypography.monoSmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BandLabel extends StatelessWidget {
  final String label;

  const _BandLabel(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.accentViolet.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(3),
        border:
            Border.all(color: AppColors.accentViolet.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: AppTypography.badge.copyWith(color: AppColors.chartViolet),
      ),
    );
  }
}

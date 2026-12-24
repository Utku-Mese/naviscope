import 'package:flutter/material.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../shared/clipboard.dart';
import '../../tools/geo/coordinate_format.dart';
import '../../tools/geo/mgrs.dart';
import '../../tools/geo/utm.dart';

/// The position in the format chosen in the settings.
class HeroPositionCard extends StatelessWidget {
  final double latitude;
  final double longitude;
  final CoordinateFormat format;
  final bool isLive;

  const HeroPositionCard({
    super.key,
    required this.latitude,
    required this.longitude,
    required this.format,
    this.isLive = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    // UTM and MGRS stop near the poles; decimal degrees work everywhere.
    final formatted = formatCoordinate(latitude, longitude, format);
    final usedFormat = formatted == null ? CoordinateFormat.decimal : format;
    final text = formatted ??
        formatCoordinate(latitude, longitude, CoordinateFormat.decimal)!;
    final secondary = formatCoordinate(
      latitude,
      longitude,
      usedFormat == CoordinateFormat.decimal
          ? CoordinateFormat.dms
          : CoordinateFormat.decimal,
    )!;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isLive
              ? AppColors.accentCyan.withValues(alpha: 0.4)
              : AppColors.border,
        ),
        boxShadow: isLive
            ? [
                BoxShadow(
                  color: AppColors.accentCyan.withValues(alpha: 0.07),
                  blurRadius: 20,
                ),
              ]
            : null,
      ),
      padding: const EdgeInsets.fromLTRB(20, 6, 6, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.positionLabel, style: AppTypography.fieldLabel),
              ),
              IconButton(
                onPressed: () => copyToClipboard(context, text),
                tooltip: l10n.actionCopy,
                icon: const Icon(Icons.copy_outlined),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final (label, value) in _rows(l10n, usedFormat)) ...[
                  _CoordinateRow(label: label, value: value, isLive: isLive),
                  const SizedBox(height: 10),
                ],
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(secondary, style: AppTypography.monoSmall),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<(String?, String)> _rows(
    AppLocalizations l10n,
    CoordinateFormat format,
  ) {
    switch (format) {
      case CoordinateFormat.decimal:
        return [
          (l10n.latLabel, formatDecimalDegrees(latitude)),
          (l10n.lonLabel, formatDecimalDegrees(longitude)),
        ];
      case CoordinateFormat.dms:
        return [
          (l10n.latLabel, formatLatitudeDms(latitude)),
          (l10n.lonLabel, formatLongitudeDms(longitude)),
        ];
      case CoordinateFormat.utm:
        final utm = latLonToUtm(latitude, longitude)!;
        return [
          (l10n.dashZoneLabel, '${utm.zone}${utm.band}'),
          (l10n.dashEastingLabel, '${utm.easting.floor()} m'),
          (l10n.dashNorthingLabel, '${utm.northing.floor()} m'),
        ];
      case CoordinateFormat.mgrs:
        return [(null, latLonToMgrs(latitude, longitude)!)];
    }
  }
}

class _CoordinateRow extends StatelessWidget {
  final String? label;
  final String value;
  final bool isLive;

  const _CoordinateRow({
    required this.label,
    required this.value,
    required this.isLive,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        children: [
          if (label != null)
            SizedBox(
              width: MediaQuery.textScalerOf(context).scale(58),
              child: Text(label!, style: AppTypography.fieldLabel),
            ),
          Text(
            value,
            style: AppTypography.primaryValue.copyWith(
              color: isLive ? AppColors.textPrimary : AppColors.textTertiary,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }
}

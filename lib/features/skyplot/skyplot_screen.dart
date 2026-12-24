import 'package:flutter/material.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../domain/enums/gnss_constellation.dart';
import '../../domain/models/gnss_snapshot.dart';
import '../../l10n/extensions/gnss_constellation_l10n.dart';
import '../../shared/layout.dart';
import '../../shared/painters/skyplot_painter.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/satellite_gate.dart';

class SkyplotScreen extends StatefulWidget {
  const SkyplotScreen({super.key});

  @override
  State<SkyplotScreen> createState() => _SkyplotScreenState();
}

class _SkyplotScreenState extends State<SkyplotScreen> {
  double _elevationMask = 0;

  @override
  Widget build(BuildContext context) {
    return SatelliteGate(
      title: AppLocalizations.of(context)!.skyViewTitle,
      builder: (_, gnss) => _buildPlot(gnss),
    );
  }

  Widget _buildPlot(GnssSnapshot gnss) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            children: [
              Text(l10n.skyViewTitle),
              const SizedBox(width: 12),
              Text(
                l10n.skyVisibleCount(gnss.satellitesVisible),
                style: AppTypography.bodySecondary,
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: pagePadding(context),
        children: [
          AppCard(
            child: Center(
              child: ConstrainedBox(
                // Keeps the plot on screen in landscape and on tablets.
                constraints: const BoxConstraints(maxWidth: 480),
                child: AspectRatio(
                  aspectRatio: 1,
                  child: Semantics(
                    image: true,
                    label: l10n.satellitesUsedOfVisible(
                        gnss.satellitesUsedInFix, gnss.satellitesVisible),
                    child: CustomPaint(
                      painter: SkyplotPainter(
                        satellites: gnss.satellites,
                        elevationMask: _elevationMask,
                        ringLabel30: l10n.skyplotRing30,
                        ringLabel60: l10n.skyplotRing60,
                        cardinalNorth: l10n.cardinalNorth,
                        cardinalEast: l10n.cardinalEast,
                        cardinalSouth: l10n.cardinalSouth,
                        cardinalWest: l10n.cardinalWest,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _ElevationMaskControl(
            value: _elevationMask,
            onChanged: (v) => setState(() => _elevationMask = v),
          ),
          const SizedBox(height: 12),
          _SkyplotLegend(constellations: gnss.byConstellation.keys.toList()),
        ],
      ),
    );
  }
}

class _ElevationMaskControl extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;

  const _ElevationMaskControl({
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.elevationMask, style: AppTypography.fieldLabel),
              ),
              Text(
                '${value.toStringAsFixed(0)}°',
                style: AppTypography.denseValue.copyWith(
                  color: AppColors.accentCyan,
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderThemeData(
              activeTrackColor: AppColors.accentCyan,
              inactiveTrackColor: AppColors.border,
              thumbColor: AppColors.accentCyan,
              overlayColor: AppColors.accentCyan.withValues(alpha: 0.15),
              trackHeight: 3,
            ),
            child: Slider(
              value: value,
              min: 0,
              max: 45,
              divisions: 9,
              label: '${value.toStringAsFixed(0)}°',
              semanticFormatterCallback: (v) => '${v.toStringAsFixed(0)}°',
              onChanged: onChanged,
            ),
          ),
          Text(l10n.skyMaskHint, style: AppTypography.caption),
        ],
      ),
    );
  }
}

class _SkyplotLegend extends StatelessWidget {
  final List<GnssConstellation> constellations;

  const _SkyplotLegend({required this.constellations});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.legend, style: AppTypography.fieldLabel),
          const SizedBox(height: 10),
          Wrap(
            spacing: 12,
            runSpacing: 8,
            children: [
              _LegendItem(
                  label: l10n.legendUsedInFix,
                  isUsed: true,
                  color: AppColors.accentCyan),
              _LegendItem(
                  label: l10n.legendNotInFix,
                  isUsed: false,
                  color: AppColors.textTertiary),
              ...constellations.map((c) => _ConstellationLegendItem(c)),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  final String label;
  final bool isUsed;
  final Color color;

  const _LegendItem({
    required this.label,
    required this.isUsed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: isUsed ? color : Colors.transparent,
            border: Border.all(color: color, width: 1.5),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppTypography.caption),
      ],
    );
  }
}

class _ConstellationLegendItem extends StatelessWidget {
  final GnssConstellation constellation;

  const _ConstellationLegendItem(this.constellation);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: constellation.color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          constellation.localizedDisplayName(l10n),
          style: AppTypography.caption,
        ),
      ],
    );
  }
}

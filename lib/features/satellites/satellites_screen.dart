import 'package:flutter/material.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../domain/enums/gnss_constellation.dart';
import '../../domain/models/device_capabilities.dart';
import '../../domain/models/gnss_snapshot.dart';
import '../../domain/models/satellite_info.dart';
import '../../shared/layout.dart';
import '../../shared/widgets/satellite_gate.dart';
import 'widgets/constellation_filter.dart';
import 'widgets/dop_card.dart';
import 'widgets/satellite_list_item.dart';
import 'widgets/signal_bars_panel.dart';

class SatellitesScreen extends StatefulWidget {
  const SatellitesScreen({super.key});

  @override
  State<SatellitesScreen> createState() => _SatellitesScreenState();
}

class _SatellitesScreenState extends State<SatellitesScreen> {
  GnssConstellation? _filterConstellation;
  bool _showUsedOnly = false;

  @override
  Widget build(BuildContext context) {
    return SatelliteGate(
      title: AppLocalizations.of(context)!.satellitesTitle,
      builder: _buildList,
    );
  }

  List<SatelliteInfo> _filtered(GnssSnapshot gnss) {
    return [
      for (final satellite in gnss.satellites)
        if ((_filterConstellation == null ||
                satellite.constellation == _filterConstellation) &&
            (!_showUsedOnly || satellite.usedInFix))
          satellite,
    ]..sort((a, b) => b.cn0DbHz.compareTo(a.cn0DbHz));
  }

  Widget _buildList(DeviceCapabilities caps, GnssSnapshot gnss) {
    final l10n = AppLocalizations.of(context)!;
    final satellites = _filtered(gnss);
    final padding = pagePadding(context);

    return Scaffold(
      appBar: AppBar(
        title: Semantics(
          label: l10n.satellitesUsedOfVisible(
              gnss.satellitesUsedInFix, gnss.satellitesVisible),
          excludeSemantics: true,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(l10n.satellitesTitle),
                const SizedBox(width: 12),
                Text(
                  '${gnss.satellitesUsedInFix} / ${gnss.satellitesVisible}',
                  style: AppTypography.primaryValue.copyWith(
                    fontSize: 16,
                    color: AppColors.accentCyan,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: padding.copyWith(bottom: 0),
            sliver: SliverList.list(children: [
              SignalBarsPanel(satellites: gnss.satellites),
              const SizedBox(height: 10),
              DopCard(dop: gnss.dop),
              const SizedBox(height: 4),
              ConstellationFilter(
                // A chosen system stays listed even while it has no signal,
                // so the filter can always be switched off again.
                available: {
                  ...gnss.byConstellation.keys,
                  if (_filterConstellation != null) _filterConstellation!,
                }.toList()
                  ..sort((a, b) => a.index.compareTo(b.index)),
                selected: _filterConstellation,
                showUsedOnly: _showUsedOnly,
                onConstellationSelected: (c) =>
                    setState(() => _filterConstellation = c),
                onToggleUsedOnly: () =>
                    setState(() => _showUsedOnly = !_showUsedOnly),
              ),
              const SizedBox(height: 4),
              if (satellites.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Text(
                    l10n.satFilterEmpty,
                    style: AppTypography.bodySecondary,
                    textAlign: TextAlign.center,
                  ),
                ),
            ]),
          ),
          SliverPadding(
            padding: padding.copyWith(top: 0),
            sliver: SliverList.builder(
              itemCount: satellites.length,
              itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: SatelliteListItem(
                  satellite: satellites[index],
                  hasCarrierFrequency: caps.hasCarrierFrequency,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

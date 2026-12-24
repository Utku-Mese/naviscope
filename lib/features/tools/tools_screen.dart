import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../shared/layout.dart';
import '../../shared/widgets/app_card.dart';

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.moreToolsTitle)),
      body: ListView(
        padding: pagePadding(context),
        children: [
          NavigationCard(
            icon: Icons.explore_outlined,
            title: l10n.compassTitle,
            subtitle: l10n.compassSubtitle,
            onTap: () => context.push('/tools/compass'),
          ),
          const SizedBox(height: 10),
          NavigationCard(
            icon: Icons.speed_outlined,
            title: l10n.speedometerTitle,
            subtitle: l10n.speedometerSubtitle,
            onTap: () => context.push('/tools/speedometer'),
          ),
          const SizedBox(height: 10),
          NavigationCard(
            icon: Icons.pin_drop_outlined,
            title: l10n.coordinatesTitle,
            subtitle: l10n.coordinatesSubtitle,
            onTap: () => context.push('/tools/coordinates'),
          ),
        ],
      ),
    );
  }
}

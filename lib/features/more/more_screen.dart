import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../shared/layout.dart';
import '../../shared/widgets/app_card.dart';

/// Everything that is not live telemetry. Works without location access.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final entries = [
      ('/sessions', Icons.route_outlined, l10n.moreSessionsTitle,
          l10n.moreSessionsSubtitle),
      ('/tools', Icons.explore_outlined, l10n.moreToolsTitle,
          l10n.moreToolsSubtitle),
      ('/learn', Icons.menu_book_outlined, l10n.moreLearnTitle,
          l10n.moreLearnSubtitle),
      ('/device', Icons.developer_board_outlined, l10n.moreDeviceTitle,
          l10n.moreDeviceSubtitle),
      ('/settings', Icons.tune, l10n.moreSettingsTitle,
          l10n.moreSettingsSubtitle),
      ('/about', Icons.info_outline, l10n.moreAboutTitle,
          l10n.moreAboutSubtitle),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(l10n.moreTitle)),
      body: ListView(
        padding: pagePadding(context),
        children: [
          for (final (route, icon, title, subtitle) in entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: NavigationCard(
                icon: icon,
                title: title,
                subtitle: subtitle,
                onTap: () => context.push(route),
              ),
            ),
        ],
      ),
    );
  }
}

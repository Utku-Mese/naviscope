import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../shared/layout.dart';
import '../../shared/open_link.dart';
import '../../shared/widgets/app_card.dart';

/// For example "1.0.0 (1)".
final appVersionProvider = FutureProvider<String>((ref) async {
  final info = await PackageInfo.fromPlatform();
  return info.buildNumber.isEmpty
      ? info.version
      : '${info.version} (${info.buildNumber})';
});

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final version = ref.watch(appVersionProvider).valueOrNull;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.moreAboutTitle)),
      body: ListView(
        padding: pagePadding(context),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.satellite_alt,
                        size: 32, color: AppColors.accentCyan),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.appTitle,
                            style: AppTypography.screenTitle
                                .copyWith(fontSize: 20),
                          ),
                          if (version != null)
                            Text(
                              l10n.aboutVersion(version),
                              style: AppTypography.caption,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(l10n.aboutDescription, style: AppTypography.bodySecondary),
                const SizedBox(height: 10),
                Text(l10n.learnDisclaimer, style: AppTypography.caption),
              ],
            ),
          ),
          const SizedBox(height: 10),
          AppCard(
            title: l10n.aboutPrivacyTitle,
            child: Text(l10n.aboutPrivacyBody,
                style: AppTypography.bodySecondary),
          ),
          const SizedBox(height: 10),
          NavigationCard(
            icon: Icons.privacy_tip_outlined,
            title: l10n.aboutPrivacyPolicy,
            trailing: Icons.open_in_new,
            onTap: () => openLink(context, ref, privacyPolicyUrl),
          ),
          const SizedBox(height: 10),
          NavigationCard(
            icon: Icons.map_outlined,
            title: l10n.aboutMapData,
            subtitle: 'openstreetmap.org/copyright',
            trailing: Icons.open_in_new,
            onTap: () => openLink(context, ref, osmCopyrightUrl),
          ),
          const SizedBox(height: 10),
          NavigationCard(
            icon: Icons.description_outlined,
            title: l10n.aboutLicences,
            onTap: () => showLicensePage(
              context: context,
              applicationName: l10n.appTitle,
              applicationVersion: version,
            ),
          ),
        ],
      ),
    );
  }
}

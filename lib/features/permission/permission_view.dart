import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../shared/widgets/state_view.dart';
import 'location_access.dart';

/// Asks for location access, or points to the settings when Android no
/// longer shows its own question.
class PermissionView extends ConsumerWidget {
  final bool isBlocked;

  const PermissionView({super.key, required this.isBlocked});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final notifier = ref.read(locationAccessProvider.notifier);

    if (isBlocked) {
      return StateView(
        icon: Icons.lock_outline,
        color: AppColors.warningAmber,
        title: l10n.permBlockedTitle,
        message: l10n.permBlockedBody,
        actionLabel: l10n.actionOpenSettings,
        onAction: notifier.openAppSettings,
        // Dismissing Android's question without an answer looks the same as
        // refusing it for good, so asking again can still work.
        secondaryLabel: l10n.actionRetry,
        onSecondary: notifier.requestPermission,
        note: l10n.permFooterPrivacy,
      );
    }

    return StateView(
      icon: Icons.satellite_alt,
      title: l10n.permScreenTitle,
      message: l10n.permScreenBody,
      details: [
        _FeatureRow(
            icon: Icons.satellite_alt_outlined,
            text: l10n.permFeatureSatellite),
        _FeatureRow(
            icon: Icons.place_outlined, text: l10n.permFeaturePosition),
        _FeatureRow(icon: Icons.speed_outlined, text: l10n.permFeatureMotion),
        _FeatureRow(icon: Icons.map_outlined, text: l10n.permFeatureMap),
      ],
      actionLabel: l10n.permGrantButton,
      onAction: notifier.requestPermission,
      note: l10n.permFooterPrivacy,
    );
  }
}

class _FeatureRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _FeatureRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.accentCyan),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: AppTypography.body)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../shared/widgets/app_card.dart';
import '../../permission/location_access.dart';

/// Current location access, with the button that improves it if needed.
class PermissionCard extends ConsumerWidget {
  const PermissionCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final access = ref.watch(locationAccessProvider);
    if (access == null) return const SizedBox.shrink();
    final notifier = ref.read(locationAccessProvider.notifier);

    final (text, color, actionLabel, onAction) = switch (access.permission) {
      LocationPermissionLevel.denied => (
          l10n.locationRequired,
          AppColors.errorRed,
          l10n.permGrantButton,
          notifier.requestPermission,
        ),
      LocationPermissionLevel.blocked => (
          l10n.locationRequired,
          AppColors.errorRed,
          l10n.actionOpenSettings,
          notifier.openAppSettings,
        ),
      _ when !access.servicesEnabled => (
          l10n.stateServicesOffTitle,
          AppColors.warningAmber,
          l10n.stateServicesOffAction,
          notifier.openLocationSettings,
        ),
      LocationPermissionLevel.approximate => (
          l10n.locationGrantedApproximate,
          AppColors.warningAmber,
          l10n.statePreciseAction,
          notifier.requestPrecise,
        ),
      LocationPermissionLevel.precise => (
          l10n.locationGrantedPrecise,
          AppColors.accentGreen,
          null,
          null,
        ),
    };

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.my_location, color: color),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.locationPermissionTitle,
                        style: AppTypography.fieldLabel),
                    const SizedBox(height: 2),
                    Text(text, style: AppTypography.body),
                  ],
                ),
              ),
            ],
          ),
          if (actionLabel != null) ...[
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ],
      ),
    );
  }
}

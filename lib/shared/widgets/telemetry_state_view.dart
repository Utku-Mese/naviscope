import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../domain/enums/telemetry_issue.dart';
import '../../features/permission/location_access.dart';
import '../../features/permission/permission_view.dart';
import '../../state/providers.dart';
import 'state_view.dart';

/// Shown instead of data that needs a position while there is none: what stands in the way and
/// a button that helps, or that the search is still running.
class TelemetryStateView extends ConsumerWidget {
  const TelemetryStateView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final telemetry = ref.watch(telemetryStreamProvider);
    final gnss = telemetry.valueOrNull?.gnss;

    return switch (ref.watch(telemetryIssueProvider)) {
      TelemetryIssue.permissionDenied => PermissionView(
          isBlocked: ref.watch(locationAccessProvider)?.permission ==
              LocationPermissionLevel.blocked,
        ),
      TelemetryIssue.locationServicesDisabled => const LocationOffView(),
      TelemetryIssue.noProvider => StateView(
          icon: Icons.location_disabled_outlined,
          color: AppColors.warningAmber,
          title: l10n.stateNoProviderTitle,
          message: l10n.stateNoProviderBody,
          actionLabel: l10n.stateNoGnssAction,
          onAction: () => context.push('/device'),
        ),
      null when telemetry.hasError => StateView.error(
          context,
          onRetry: () => ref.invalidate(telemetryStreamProvider),
        ),
      null => StateView.searching(
          context,
          note: gnss == null || gnss.satellites.isEmpty
              ? null
              : l10n.satellitesUsedOfVisible(
                  gnss.satellitesUsedInFix, gnss.satellitesVisible),
        ),
    };
  }
}

/// The phone-wide Location switch is off.
class LocationOffView extends ConsumerWidget {
  const LocationOffView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return StateView(
      icon: Icons.location_off_outlined,
      color: AppColors.warningAmber,
      title: l10n.stateServicesOffTitle,
      message: l10n.stateServicesOffBody,
      actionLabel: l10n.stateServicesOffAction,
      onAction: ref.read(locationAccessProvider.notifier).openLocationSettings,
    );
  }
}

/// The latest frame, or null while an issue makes it meaningless. It may have
/// satellites but no position yet.
final usableFrameProvider = Provider.autoDispose(
  (ref) => ref.watch(telemetryIssueProvider) == null
      ? ref.watch(latestFrameProvider)
      : null,
);

/// The latest position, or null while there is none.
final usableLocationProvider = Provider.autoDispose(
  (ref) => ref.watch(usableFrameProvider)?.location,
);

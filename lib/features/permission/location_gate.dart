import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../shared/widgets/state_view.dart';
import 'location_access.dart';
import 'permission_view.dart';

/// A whole screen that needs location: shows [child] once location can be
/// read, and until then what is missing, under an app bar with [title].
class LocationGate extends ConsumerWidget {
  final String title;
  final Widget child;

  const LocationGate({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isReady =
        ref.watch(locationAccessProvider.select((a) => a?.isReady ?? false));
    if (isReady) return child;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: LocationGateBody(child: child),
    );
  }
}

/// Like [LocationGate], for a part of a screen that has its own app bar.
class LocationGateBody extends ConsumerWidget {
  final Widget child;

  const LocationGateBody({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(locationAccessProvider);
    if (access == null) {
      return const Center(child: CircularProgressIndicator());
    }
    if (access.isReady) return child;
    if (!access.permission.isUsable) {
      return PermissionView(
        isBlocked: access.permission == LocationPermissionLevel.blocked,
      );
    }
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

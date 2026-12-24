import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../domain/enums/gnss_capability_level.dart';
import '../../domain/models/device_capabilities.dart';
import '../../domain/models/gnss_snapshot.dart';
import '../../features/permission/location_access.dart';
import '../../state/providers.dart';
import 'state_view.dart';

/// Builds [builder] once satellites have been received. Until then it says
/// why there are none: no receiver, no precise location, or still searching.
class SatelliteGate extends ConsumerWidget {
  final String title;
  final Widget Function(DeviceCapabilities caps, GnssSnapshot gnss) builder;

  const SatelliteGate({super.key, required this.title, required this.builder});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final capsAsync = ref.watch(deviceCapabilitiesProvider);
    final frameAsync = ref.watch(telemetryStreamProvider);
    final caps = capsAsync.valueOrNull;
    final gnss = frameAsync.valueOrNull?.gnss;

    if (caps != null &&
        caps.gnssLevel.canShowSatellites &&
        gnss != null &&
        gnss.satellites.isNotEmpty) {
      return builder(caps, gnss);
    }
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: _reason(context, ref, capsAsync, frameAsync),
    );
  }

  Widget _reason(
    BuildContext context,
    WidgetRef ref,
    AsyncValue<DeviceCapabilities> capsAsync,
    AsyncValue<Object> frameAsync,
  ) {
    final l10n = AppLocalizations.of(context)!;
    final caps = capsAsync.valueOrNull;

    if (caps == null) {
      if (!capsAsync.hasError) {
        return const Center(child: CircularProgressIndicator());
      }
      return StateView.error(
        context,
        onRetry: () => ref.invalidate(deviceCapabilitiesProvider),
      );
    }

    switch (caps.gnssLevel) {
      case GnssCapabilityLevel.unavailable:
        return StateView(
          icon: Icons.wifi,
          color: AppColors.warningAmber,
          title: l10n.stateNoGnssTitle,
          message: l10n.stateNoGnssBody,
          actionLabel: l10n.stateNoGnssAction,
          onAction: () => context.push('/device'),
        );
      case GnssCapabilityLevel.partialAndroid:
        return StateView(
          icon: Icons.android,
          color: AppColors.warningAmber,
          title: l10n.platformLimitAndroidApiTitle,
          message: l10n.platformLimitAndroidApiBody,
          note: l10n.platformLimitAndroidApiNote,
          actionLabel: l10n.stateNoGnssAction,
          onAction: () => context.push('/device'),
        );
      case GnssCapabilityLevel.iosLocationOnly:
        return StateView(
          icon: Icons.phone_iphone,
          color: AppColors.warningAmber,
          title: l10n.platformLimitIosSatTitle,
          message: l10n.platformLimitIosSatBody,
          note: l10n.platformLimitIosSatNote,
        );
      case GnssCapabilityLevel.permissionDenied:
      case GnssCapabilityLevel.full:
        break;
    }

    final access = ref.watch(locationAccessProvider);
    if (access?.permission == LocationPermissionLevel.approximate ||
        !caps.hasFineLocationPermission) {
      return StateView(
        icon: Icons.location_searching,
        color: AppColors.warningAmber,
        title: l10n.statePreciseTitle,
        message: l10n.statePreciseBody,
        actionLabel: l10n.statePreciseAction,
        onAction: ref.read(locationAccessProvider.notifier).requestPrecise,
      );
    }
    if (frameAsync.hasError && !frameAsync.hasValue) {
      return StateView.error(
        context,
        onRetry: () => ref.invalidate(telemetryStreamProvider),
      );
    }
    return StateView(
      icon: Icons.satellite_alt_outlined,
      isBusy: true,
      title: l10n.stateNoSatellitesTitle,
      message: l10n.stateNoSatellitesBody,
      actionLabel: l10n.stateSearchingAction,
      onAction: () => context.push('/learn'),
    );
  }
}

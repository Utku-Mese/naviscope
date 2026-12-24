import 'dart:async';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../core/permissions/permission_handler.dart';
import '../../data/providers/mock_gnss_provider.dart';
import '../../state/providers.dart';

enum LocationPermissionLevel {
  /// Not allowed, but the system will still show its question.
  denied,

  /// Not allowed, and only the user can change that in the system settings.
  blocked,

  /// Android 12+: the user picked "Approximate". No satellite data.
  approximate,
  precise;

  bool get isUsable => this == approximate || this == precise;
}

/// What stands between the app and live location data.
class LocationAccess {
  final LocationPermissionLevel permission;

  /// The phone-wide Location switch.
  final bool servicesEnabled;

  const LocationAccess({
    required this.permission,
    required this.servicesEnabled,
  });

  bool get isReady => permission.isUsable && servicesEnabled;

  @override
  bool operator ==(Object other) =>
      other is LocationAccess &&
      other.permission == permission &&
      other.servicesEnabled == servicesEnabled;

  @override
  int get hashCode => Object.hash(permission, servicesEnabled);
}

/// The platform calls behind [LocationAccessNotifier].
abstract interface class LocationAccessService {
  /// Reads the current state without showing anything to the user.
  Future<LocationAccess> check();

  /// Shows the system permission question if the system still allows it.
  Future<LocationPermissionLevel> requestPermission();

  /// Fires when the phone-wide Location switch changes.
  Stream<void> get servicesChanged;

  Future<void> openAppSettings();

  Future<void> openLocationSettings();
}

class DeviceLocationAccessService implements LocationAccessService {
  const DeviceLocationAccessService();

  @override
  Future<LocationAccess> check() async {
    var permission = await _level(await Geolocator.checkPermission());
    // Geolocator learns this only by asking. permission_handler remembers a
    // final refusal, so the button leads to the settings right away.
    if (permission == LocationPermissionLevel.denied &&
        await NaviPermissionHandler().checkLocationPermission() ==
            NaviPermissionStatus.permanentlyDenied) {
      permission = LocationPermissionLevel.blocked;
    }
    return LocationAccess(
      permission: permission,
      servicesEnabled: await Geolocator.isLocationServiceEnabled(),
    );
  }

  @override
  Future<LocationPermissionLevel> requestPermission() async =>
      _level(await Geolocator.requestPermission());

  Future<LocationPermissionLevel> _level(LocationPermission permission) async {
    switch (permission) {
      case LocationPermission.always:
      case LocationPermission.whileInUse:
        final accuracy = await Geolocator.getLocationAccuracy();
        return accuracy == LocationAccuracyStatus.reduced
            ? LocationPermissionLevel.approximate
            : LocationPermissionLevel.precise;
      case LocationPermission.deniedForever:
        return LocationPermissionLevel.blocked;
      case LocationPermission.denied:
      case LocationPermission.unableToDetermine:
        return LocationPermissionLevel.denied;
    }
  }

  @override
  Stream<void> get servicesChanged =>
      Geolocator.getServiceStatusStream().handleError((_) {});

  @override
  Future<void> openAppSettings() => NaviPermissionHandler().openSettings();

  @override
  Future<void> openLocationSettings() async {
    // Geolocator opens the Location switch itself on Android; iOS has no
    // direct link and falls back to the app's own settings page.
    await Geolocator.openLocationSettings();
  }
}

/// Used with the simulated receiver, which needs no permission.
class _SimulatedLocationAccessService implements LocationAccessService {
  const _SimulatedLocationAccessService();

  @override
  Future<LocationAccess> check() async => const LocationAccess(
        permission: LocationPermissionLevel.precise,
        servicesEnabled: true,
      );

  @override
  Future<LocationPermissionLevel> requestPermission() async =>
      LocationPermissionLevel.precise;

  @override
  Stream<void> get servicesChanged => const Stream.empty();

  @override
  Future<void> openAppSettings() async {}

  @override
  Future<void> openLocationSettings() async {}
}

final locationAccessServiceProvider = Provider<LocationAccessService>((ref) {
  final isSimulated =
      ref.watch(telemetryRepositoryProvider) is MockGnssProvider;
  return isSimulated || !(Platform.isAndroid || Platform.isIOS)
      ? const _SimulatedLocationAccessService()
      : const DeviceLocationAccessService();
});

/// Current [LocationAccess]; null until it has been read for the first time.
final locationAccessProvider =
    StateNotifierProvider<LocationAccessNotifier, LocationAccess?>(
  (ref) => LocationAccessNotifier(ref, ref.watch(locationAccessServiceProvider)),
);

class LocationAccessNotifier extends StateNotifier<LocationAccess?> {
  final Ref _ref;
  final LocationAccessService _service;
  late final StreamSubscription<void> _servicesSubscription;
  bool _isRequesting = false;
  bool _askedForPrecise = false;

  LocationAccessNotifier(this._ref, this._service) : super(null) {
    _servicesSubscription = _service.servicesChanged.listen((_) => refresh());
    refresh();
  }

  /// Re-reads the state, for example after returning from the settings.
  Future<void> refresh() async {
    try {
      _apply(await _service.check());
    } catch (_) {
      // Leave a known state alone. With nothing known, show the permission
      // page: its button tries again.
      if (state == null) {
        _apply(const LocationAccess(
          permission: LocationPermissionLevel.denied,
          servicesEnabled: true,
        ));
      }
    }
  }

  Future<void> requestPermission() async {
    if (_isRequesting) return;
    _isRequesting = true;
    try {
      final answer = await _service.requestPermission();
      final current = await _service.check();
      // The answer covers the last question only: someone who refuses the
      // upgrade to precise still has approximate access.
      _apply(LocationAccess(
        permission:
            current.permission.isUsable ? current.permission : answer,
        servicesEnabled: current.servicesEnabled,
      ));
    } catch (_) {
      await refresh();
    } finally {
      _isRequesting = false;
    }
  }

  /// Upgrades approximate to precise location. Android shows its question
  /// once or twice at most; after that only the settings page can help.
  Future<void> requestPrecise() async {
    if (_askedForPrecise) return openAppSettings();
    _askedForPrecise = true;
    await requestPermission();
  }

  Future<void> openAppSettings() => _open(_service.openAppSettings);

  Future<void> openLocationSettings() => _open(_service.openLocationSettings);

  Future<void> _open(Future<void> Function() page) async {
    try {
      await page();
    } catch (_) {
      // A few vendor builds lack these pages. The on-screen text already says
      // where to find the setting.
    }
  }

  void _apply(LocationAccess next) {
    if (!mounted) return;
    final previous = state;
    // check() cannot always tell "blocked" from "denied"; keep what the last
    // request found out until access is granted.
    if (previous?.permission == LocationPermissionLevel.blocked &&
        next.permission == LocationPermissionLevel.denied &&
        !_isRequesting) {
      next = LocationAccess(
        permission: LocationPermissionLevel.blocked,
        servicesEnabled: next.servicesEnabled,
      );
    }
    state = next;

    // The native listeners attach only to what is allowed and switched on at
    // that moment, so they have to be restarted when that improves.
    if (previous != null && previous != next && next.isReady) {
      _ref.invalidate(telemetryStreamProvider);
      _ref.invalidate(deviceCapabilitiesProvider);
    }
  }

  @override
  void dispose() {
    _servicesSubscription.cancel();
    super.dispose();
  }
}

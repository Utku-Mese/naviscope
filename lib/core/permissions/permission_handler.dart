import 'package:geolocator/geolocator.dart' as geo;
import 'package:permission_handler/permission_handler.dart' as ph;

enum NaviPermissionStatus { granted, denied, permanentlyDenied, restricted }

class NaviPermissionHandler {
  /// Shows the system dialog when possible. Approximate-only access counts as
  /// granted: positions still work, only satellite data needs precise access.
  Future<NaviPermissionStatus> requestLocationPermission() async {
    final status = await ph.Permission.locationWhenInUse.request();
    return await _hasAnyLocationAccess()
        ? NaviPermissionStatus.granted
        : _map(status);
  }

  Future<NaviPermissionStatus> checkLocationPermission() async {
    if (await _hasAnyLocationAccess()) return NaviPermissionStatus.granted;
    return _map(await ph.Permission.locationWhenInUse.status);
  }

  // permission_handler reports "denied" unless precise AND approximate access
  // are granted, which would lock out users who chose approximate location.
  Future<bool> _hasAnyLocationAccess() async {
    final access = await geo.Geolocator.checkPermission();
    return access == geo.LocationPermission.always ||
        access == geo.LocationPermission.whileInUse;
  }

  Future<void> openSettings() => ph.openAppSettings();

  NaviPermissionStatus _map(ph.PermissionStatus status) {
    switch (status) {
      case ph.PermissionStatus.granted:
      case ph.PermissionStatus.limited:
        return NaviPermissionStatus.granted;
      case ph.PermissionStatus.permanentlyDenied:
        return NaviPermissionStatus.permanentlyDenied;
      case ph.PermissionStatus.restricted:
        return NaviPermissionStatus.restricted;
      default:
        return NaviPermissionStatus.denied;
    }
  }
}

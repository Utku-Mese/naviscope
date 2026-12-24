import 'dart:io';
import 'dart:async';

import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'app_lifecycle.dart';
export 'locale_notifier.dart';
export 'onboarding_notifier.dart';
export 'recording_notifier.dart';
export 'sessions_provider.dart';

import '../data/providers/android_gnss_provider.dart';
import '../data/providers/ios_location_provider.dart';
import '../data/providers/mock_gnss_provider.dart';
import '../domain/enums/telemetry_issue.dart';
import '../domain/models/device_capabilities.dart';
import '../domain/models/telemetry_frame.dart';
import '../domain/repositories/telemetry_repository.dart';
import 'app_lifecycle.dart';

// Mock/synthetic telemetry (demo without hardware). Off by default so the app
// uses real GNSS/location on device. Enable with:
//   flutter run --dart-define=NAVISCOPE_MOCK=true
const bool _useMock = bool.fromEnvironment('NAVISCOPE_MOCK', defaultValue: false);

// --- Repository provider ---

final telemetryRepositoryProvider = Provider<TelemetryRepository>((ref) {
  final TelemetryRepository repo;

  if (_useMock) {
    repo = MockGnssProvider();
  } else if (Platform.isAndroid) {
    repo = AndroidGnssProvider();
  } else if (Platform.isIOS) {
    repo = IosLocationProvider();
  } else {
    // Desktop/web — use mock for now
    repo = MockGnssProvider();
  }

  ref.onDispose(repo.dispose);
  return repo;
});

// --- Capability detection ---

final deviceCapabilitiesProvider = FutureProvider<DeviceCapabilities>((ref) {
  final repo = ref.watch(telemetryRepositoryProvider);
  return repo.getCapabilities();
});

// --- Live telemetry stream ---

/// Bumped when an issue is resolved so the stream shows "loading" again
/// instead of an outdated error.
final _telemetryEpochProvider = StateProvider<int>((ref) => 0);

/// GNSS runs only while something listens to this provider and the app is
/// visible. The last frame stays available while the app is in background.
final telemetryStreamProvider =
    StreamProvider.autoDispose<TelemetryFrame>((ref) {
  ref.watch(_telemetryEpochProvider);
  final repo = ref.watch(telemetryRepositoryProvider);
  final out = StreamController<TelemetryFrame>();

  final frames = repo.telemetryStream.listen(out.add, onError: out.addError);
  final issues = repo.issues.listen((issue) {
    if (issue == null) {
      ref.read(_telemetryEpochProvider.notifier).state++;
    } else {
      out.addError(TelemetryException(issue));
    }
  });

  ref.listen<bool>(appForegroundProvider, (_, foreground) {
    unawaited(foreground ? repo.startListening() : repo.stopListening());
  }, fireImmediately: true);

  ref.onDispose(() {
    unawaited(repo.stopListening());
    unawaited(frames.cancel());
    unawaited(issues.cancel());
    unawaited(out.close());
  });
  return out.stream;
});

/// Why telemetry is unavailable, or null while it works or is starting.
final telemetryIssueProvider = Provider.autoDispose<TelemetryIssue?>((ref) {
  final telemetry = ref.watch(telemetryStreamProvider);
  final error = telemetry.error;
  if (telemetry.isLoading || error is! TelemetryException) return null;
  return error.issue;
});

// --- Latest telemetry frame (convenience) ---

final latestFrameProvider = Provider.autoDispose<TelemetryFrame?>((ref) {
  return ref.watch(telemetryStreamProvider).valueOrNull;
});

// --- Compass heading (high-frequency UI stream) ---
//
// Geolocator's Position.heading is course-over-ground; it can be missing or
// update slowly when the device is stationary. UI (map marker) benefits from a
// higher-frequency compass stream that keeps rotation smooth while stopped.
// The sensors are released when nothing listens or the app is in background.
final compassHeadingStreamProvider =
    StreamProvider.autoDispose<double?>((ref) {
  final controller = StreamController<double?>();
  StreamSubscription<CompassEvent>? sub;

  DateTime? lastEmitAt;
  double? lastHeading;

  double normalize(double deg) {
    final x = deg % 360.0;
    return x < 0 ? x + 360.0 : x;
  }

  double lerpAngle(double from, double to, double t) {
    final a = normalize(from);
    final b = normalize(to);
    var diff = b - a;
    if (diff > 180) diff -= 360;
    if (diff < -180) diff += 360;
    return normalize(a + diff * t);
  }

  void stop() {
    unawaited(sub?.cancel());
    sub = null;
  }

  void start() {
    if (sub != null) return;
    sub = FlutterCompass.events?.listen((event) {
      final raw = event.heading;
      if (raw == null || raw.isNaN) return;

      // Throttle to keep rebuild cost low but still smooth.
      final now = DateTime.now();
      if (lastEmitAt != null &&
          now.difference(lastEmitAt!) < const Duration(milliseconds: 60)) {
        return;
      }
      lastEmitAt = now;

      final h = normalize(raw);
      // Light smoothing to reduce jitter without feeling laggy.
      final smoothed = lastHeading == null ? h : lerpAngle(lastHeading!, h, 0.35);
      lastHeading = smoothed;
      controller.add(smoothed);
    }, onError: (_) {});
  }

  ref.listen<bool>(appForegroundProvider, (_, foreground) {
    foreground ? start() : stop();
  }, fireImmediately: true);

  ref.onDispose(() {
    stop();
    unawaited(controller.close());
  });

  return controller.stream;
});

// --- Permission state ---

final locationPermissionProvider =
    StateNotifierProvider<LocationPermissionNotifier, bool>((ref) {
  final notifier = LocationPermissionNotifier(
    ref.watch(telemetryRepositoryProvider),
    ref,
  );
  // The user may grant access in the system settings and come back.
  ref.listen<bool>(appForegroundProvider, (_, foreground) {
    if (foreground) unawaited(notifier.refresh());
  });
  return notifier;
});

/// False until the first permission check has finished. Lets the shell avoid
/// flashing the permission screen on every launch.
final locationPermissionCheckedProvider = StateProvider<bool>((ref) => false);

class LocationPermissionNotifier extends StateNotifier<bool> {
  final TelemetryRepository _repo;
  final Ref _ref;

  LocationPermissionNotifier(this._repo, this._ref) : super(false) {
    unawaited(refresh());
  }

  /// Re-reads the permission without showing a dialog.
  Future<void> refresh() async {
    var granted = false;
    try {
      granted = await _repo.hasPermission();
    } catch (_) {}
    if (!mounted) return;
    final changed = granted != state;
    state = granted;
    _ref.read(locationPermissionCheckedProvider.notifier).state = true;
    if (changed) _restartTelemetry();
  }

  /// Shows the system dialog when the system still allows it. Returns whether
  /// any location access is granted afterwards.
  Future<bool> request() async {
    var granted = state;
    try {
      granted = await _repo.requestPermission();
    } catch (_) {}
    if (!mounted) return granted;
    state = granted;
    // Also when access was already granted: it may now be precise.
    if (granted) _restartTelemetry();
    return granted;
  }

  void _restartTelemetry() {
    _ref.invalidate(telemetryStreamProvider);
    _ref.invalidate(deviceCapabilitiesProvider);
  }
}

import 'dart:async';

import '../../core/permissions/permission_handler.dart';
import '../../domain/enums/gnss_capability_level.dart';
import '../../domain/enums/telemetry_issue.dart';
import '../../domain/models/device_capabilities.dart';
import '../../domain/models/telemetry_frame.dart';
import '../../domain/repositories/telemetry_repository.dart';
import '../channels/gnss_channel.dart';

/// Android telemetry from the native [GnssTelemetryPlugin], which merges GPS,
/// network and fused fixes with the satellite status.
class AndroidGnssProvider implements TelemetryRepository {
  AndroidGnssProvider({Stream<Map<String, dynamic>> Function()? rawStream})
      : _openRawStream = rawStream ?? (() => GnssChannel.rawStream);

  final Stream<Map<String, dynamic>> Function() _openRawStream;
  final _frames = StreamController<TelemetryFrame>.broadcast();
  final _issues = StreamController<TelemetryIssue?>.broadcast();
  StreamSubscription<Map<String, dynamic>>? _nativeSub;
  TelemetryIssue? _lastIssue;

  // Start and stop calls can overlap (rebuilds, app switches). They run one
  // after another and only the latest wish counts.
  bool _wanted = false;
  bool _disposed = false;
  Future<void> _queue = Future.value();

  @override
  Stream<TelemetryFrame> get telemetryStream => _frames.stream;

  @override
  Stream<TelemetryIssue?> get issues => _issues.stream;

  @override
  Future<DeviceCapabilities> getCapabilities() async {
    // Always ask native: precise vs approximate access can change in Settings
    // without recreating this repository instance.
    try {
      final map = await GnssChannel.getCapabilities();
      return DeviceCapabilities.fromMap(map);
    } catch (_) {
      return const DeviceCapabilities(
        isAndroid: true,
        isIOS: false,
        platformVersion: 'Android',
        gnssLevel: GnssCapabilityLevel.partialAndroid,
        hasGnssStatus: false,
        hasGnssMeasurements: false,
        hasCarrierFrequency: false,
        hasVerticalAccuracy: false,
        hasSpeed: true,
        hasHeading: true,
      );
    }
  }

  @override
  Future<bool> hasPermission() async =>
      await NaviPermissionHandler().checkLocationPermission() ==
      NaviPermissionStatus.granted;

  @override
  Future<bool> requestPermission() async =>
      await NaviPermissionHandler().requestLocationPermission() ==
      NaviPermissionStatus.granted;

  @override
  Future<void> startListening() {
    _wanted = true;
    return _queue = _queue.then((_) => _apply());
  }

  @override
  Future<void> stopListening() {
    _wanted = false;
    return _queue = _queue.then((_) => _apply());
  }

  Future<void> _apply() async {
    if (!_wanted || _disposed) {
      final sub = _nativeSub;
      _nativeSub = null;
      try {
        await sub?.cancel();
      } catch (_) {}
      return;
    }
    if (_nativeSub == null) {
      _nativeSub = _openRawStream().listen(_onNativeEvent, onError: (_) {});
      return;
    }
    // Already attached: let native re-check permission and report its status.
    try {
      await GnssChannel.startListening();
    } catch (_) {}
  }

  void _onNativeEvent(Map<String, dynamic> map) {
    if (_disposed) return;
    final status = map['status'];
    if (status is String) {
      _onStatus(status);
      return;
    }
    try {
      _frames.add(TelemetryFrame.fromMap(map));
    } catch (_) {
      // A malformed frame is dropped; the next one arrives within a second.
    }
  }

  void _onStatus(String status) {
    final issue = switch (status) {
      'permissionDenied' => TelemetryIssue.permissionDenied,
      'locationDisabled' => TelemetryIssue.locationServicesDisabled,
      'noProvider' => TelemetryIssue.noProvider,
      _ => null,
    };
    if (issue == null && _lastIssue == null) return;
    _lastIssue = issue;
    _issues.add(issue);
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_nativeSub?.cancel());
    _nativeSub = null;
    _frames.close();
    _issues.close();
  }
}

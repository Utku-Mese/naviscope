import '../enums/telemetry_issue.dart';
import '../models/device_capabilities.dart';
import '../models/telemetry_frame.dart';

abstract class TelemetryRepository {
  Stream<TelemetryFrame> get telemetryStream;

  /// Conditions that keep telemetry from arriving. Null means the previous
  /// issue is resolved.
  Stream<TelemetryIssue?> get issues;

  Future<DeviceCapabilities> getCapabilities();

  /// Whether location access is granted. Never shows a system dialog.
  Future<bool> hasPermission();

  /// Shows the system permission dialog when the system still allows it.
  Future<bool> requestPermission();

  /// Safe to call repeatedly; calls are applied in order.
  Future<void> startListening();

  Future<void> stopListening();

  void dispose();
}

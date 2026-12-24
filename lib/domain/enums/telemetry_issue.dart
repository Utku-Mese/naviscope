/// Reasons why no telemetry can arrive at all.
enum TelemetryIssue {
  /// Location permission is missing or was revoked.
  permissionDenied,

  /// Location is switched off in the system settings.
  locationServicesDisabled,

  /// The device has no location provider.
  noProvider,
}

/// Emitted as a stream error so the UI can show a specific explanation.
class TelemetryException implements Exception {
  final TelemetryIssue issue;

  const TelemetryException(this.issue);

  @override
  String toString() => switch (issue) {
        TelemetryIssue.permissionDenied => 'Location permission is missing.',
        TelemetryIssue.locationServicesDisabled =>
          'Location is turned off in system settings.',
        TelemetryIssue.noProvider => 'This device has no location provider.',
      };
}

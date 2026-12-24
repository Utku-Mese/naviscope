import 'dart:async';

import 'package:naviscope/domain/enums/gnss_fix_type.dart';
import 'package:naviscope/domain/enums/telemetry_issue.dart';
import 'package:naviscope/domain/models/device_capabilities.dart';
import 'package:naviscope/domain/models/location_sample.dart';
import 'package:naviscope/domain/models/telemetry_frame.dart';
import 'package:naviscope/domain/repositories/telemetry_repository.dart';
import 'package:naviscope/state/providers.dart';

final t0 = DateTime.utc(2026, 1, 1, 12);

TelemetryFrame frameAt(int ms,
        {double lat = 41, double? accuracy = 4, Duration? age, int? fixMs}) =>
    TelemetryFrame(
      location: LocationSample(
        latitude: lat,
        longitude: 29,
        speed: 1,
        altitude: 100,
        horizontalAccuracy: accuracy,
        timestamp: t0.add(Duration(milliseconds: fixMs ?? ms)),
        source: LocationSource.gnss,
      ),
      receivedAt: t0.add(Duration(milliseconds: ms)),
      locationAge: age,
    );

class FakeRepository implements TelemetryRepository {
  final frames = StreamController<TelemetryFrame>.broadcast();
  final issueController = StreamController<TelemetryIssue?>.broadcast();
  bool running = false;
  int starts = 0;
  bool granted = true;
  int prompts = 0;

  @override
  Stream<TelemetryFrame> get telemetryStream => frames.stream;
  @override
  Stream<TelemetryIssue?> get issues => issueController.stream;
  @override
  Future<DeviceCapabilities> getCapabilities() async =>
      DeviceCapabilities.unknown();
  @override
  Future<bool> hasPermission() async => granted;
  @override
  Future<bool> requestPermission() async {
    prompts++;
    return granted;
  }

  @override
  Future<void> startListening() async {
    running = true;
    starts++;
  }

  @override
  Future<void> stopListening() async => running = false;
  @override
  void dispose() {
    frames.close();
    issueController.close();
  }
}

class FakeScreenAwake extends ScreenAwake {
  bool on;

  FakeScreenAwake({this.on = false});

  @override
  Future<bool> isEnabled() async => on;
  @override
  Future<void> set({required bool enabled}) async => on = enabled;
}

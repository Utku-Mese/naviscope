import 'dart:async';
import 'dart:io';

import 'package:naviscope/data/sessions/session_store.dart';
import 'package:naviscope/domain/enums/gnss_fix_type.dart';
import 'package:naviscope/domain/enums/telemetry_issue.dart';
import 'package:naviscope/domain/models/device_capabilities.dart';
import 'package:naviscope/domain/models/location_sample.dart';
import 'package:naviscope/domain/models/recorded_session.dart';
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

/// Keeps sessions in memory: real file access never completes in widget tests.
class MemoryStore extends SessionStore {
  MemoryStore(this.sessions) : super(() async => Directory.systemTemp);

  final Map<String, RecordedSession> sessions;

  @override
  Future<List<SessionSummary>> list({String? activeId}) async =>
      [for (final s in sessions.values) s.summary];

  @override
  Future<RecordedSession?> load(String id) async => sessions[id];

  @override
  Future<void> rename(String id, String name) async {
    final old = sessions[id]!;
    sessions[id] = RecordedSession(
      summary: SessionSummary(
        id: id,
        name: name.isEmpty ? null : name,
        startedAt: old.summary.startedAt,
        interrupted: old.summary.interrupted,
        stats: old.summary.stats,
      ),
      segments: old.segments,
    );
  }

  @override
  Future<void> delete(String id) async => sessions.remove(id);
}

class StubRecorder extends RecordingNotifier {
  StubRecorder(super.ref, RecordingState initial) {
    state = initial;
  }

  @override
  Future<bool> start() async {
    state = const RecordingState(sessionId: 'x');
    return true;
  }

  @override
  Future<RecordingStopResult> stop() async {
    state = RecordingState.idle;
    return RecordingStopResult.nothingRecorded;
  }
}

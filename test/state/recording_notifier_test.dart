import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/data/sessions/session_store.dart';
import 'package:naviscope/state/providers.dart';

import 'fakes.dart';

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late FakeRepository repo;
  late FakeScreenAwake screen;
  late ProviderContainer container;

  void lifecycle(AppLifecycleState state) =>
      binding.handleAppLifecycleStateChanged(state);
  Future<void> settle() =>
      Future<void>.delayed(const Duration(milliseconds: 20));
  RecordingNotifier recorder() => container.read(recordingProvider.notifier);
  RecordingState state() => container.read(recordingProvider);

  setUp(() async {
    lifecycle(AppLifecycleState.resumed);
    dir = await Directory.systemTemp.createTemp('naviscope_rec');
    repo = FakeRepository();
    screen = FakeScreenAwake();
    container = ProviderContainer(overrides: [
      telemetryRepositoryProvider.overrideWithValue(repo),
      sessionStoreProvider.overrideWithValue(SessionStore(() async => dir)),
      screenAwakeProvider.overrideWithValue(screen),
    ]);
  });
  tearDown(() async {
    container.dispose();
    await settle();
    await dir.delete(recursive: true);
    lifecycle(AppLifecycleState.resumed);
  });

  test('records, keeps GNSS and the screen on, and releases both', () async {
    expect(await recorder().start(), isTrue);
    await settle();
    expect(repo.running, isTrue);
    expect(screen.on, isTrue);
    for (var s = 0; s < 5; s++) {
      repo.frames.add(frameAt(s * 1000, lat: 41 + s * 0.0001));
    }
    await settle();
    expect(state().pointCount, 5);
    expect(state().distanceMeters, closeTo(44.4, 0.2));

    expect(await recorder().stop(), RecordingStopResult.saved);
    await settle();
    expect(state().isRecording, isFalse);
    expect(repo.running, isFalse);
    expect(screen.on, isFalse);
    final saved = (await container.read(sessionListProvider.future)).single;
    expect(saved.stats.pointCount, 5);
    expect(saved.interrupted, isFalse);
  });

  test('ignores satellites without a position', () async {
    await recorder().start();
    await settle();
    repo.frames
      ..add(satelliteFrameAt(0))
      ..add(satelliteFrameAt(1000));
    await settle();
    expect(state().isRecording, isTrue);
    expect(state().pointCount, 0);
    repo.frames
      ..add(frameAt(2000))
      ..add(satelliteFrameAt(3000))
      ..add(frameAt(4000));
    await settle();
    expect(state().pointCount, 2);
    expect(await recorder().stop(), RecordingStopResult.saved);
    final saved = (await container.read(sessionListProvider.future)).single;
    final session =
        await container.read(sessionDetailProvider(saved.id).future);
    expect(session!.segments.expand((s) => s).map((p) => p.latitude),
        everyElement(41));
  });

  test('saves nothing when only satellites were received', () async {
    await recorder().start();
    await settle();
    repo.frames.add(satelliteFrameAt(0));
    await settle();
    expect(await recorder().stop(), RecordingStopResult.nothingRecorded);
    expect(await container.read(sessionListProvider.future), isEmpty);
  });

  test('at most one point per second, valid positions only', () async {
    await recorder().start();
    await settle();
    repo.frames
      ..add(frameAt(0))
      ..add(frameAt(300)) // too soon
      ..add(frameAt(1004, age: const Duration(milliseconds: 3)))
      ..add(frameAt(1500, fixMs: 1004)) // same fix, new satellite data
      ..add(frameAt(1998))
      ..add(frameAt(3000, accuracy: 400)) // too inaccurate
      ..add(frameAt(4000, age: const Duration(minutes: 5))); // last known
    await settle();
    expect(state().pointCount, 3);
  });

  test('pauses in background and continues in a new segment', () async {
    await recorder().start();
    await settle();
    final id = state().sessionId!;
    repo.frames
      ..add(frameAt(0))
      ..add(frameAt(1000));
    await settle();

    lifecycle(AppLifecycleState.paused);
    await settle();
    expect(repo.running, isFalse);
    expect(screen.on, isFalse);
    repo.frames.add(frameAt(2000));
    await settle();
    expect(state().pointCount, 2);

    lifecycle(AppLifecycleState.resumed);
    await settle();
    expect(repo.running, isTrue);
    expect(screen.on, isTrue);
    repo.frames
      ..add(frameAt(600000))
      ..add(frameAt(601000));
    await settle();
    await recorder().stop();

    final session =
        (await container.read(sessionStoreProvider).load(id))!;
    expect(session.segments.map((s) => s.length), [2, 2]);
    expect(session.summary.stats.duration, const Duration(seconds: 2));
  });

  test('nothing is saved without a valid position', () async {
    await recorder().start();
    await settle();
    expect(await recorder().stop(), RecordingStopResult.nothingRecorded);
    expect(dir.listSync(), isEmpty);
    expect(await recorder().stop(), RecordingStopResult.notRecording);
  });

  test('leaves the screen on if it was on before', () async {
    screen.on = true;
    await recorder().start();
    await settle();
    await recorder().stop();
    await settle();
    expect(screen.on, isTrue);
  });

  test('a second start while recording changes nothing', () async {
    await Future.wait([recorder().start(), recorder().start()]);
    final id = state().sessionId;
    expect(await recorder().start(), isTrue);
    expect(state().sessionId, id);
    await recorder().stop();
  });

  test('start reports a storage problem', () async {
    container.dispose();
    final blocker = File('${dir.path}/file')..writeAsStringSync('x');
    container = ProviderContainer(overrides: [
      telemetryRepositoryProvider.overrideWithValue(repo),
      sessionStoreProvider.overrideWithValue(
          SessionStore(() async => Directory('${blocker.path}/sessions'))),
      screenAwakeProvider.overrideWithValue(screen),
    ]);
    expect(await recorder().start(), isFalse);
    expect(state().isRecording, isFalse);
    expect(screen.on, isFalse);
  });

  test('disposing the app state closes the session properly', () async {
    await recorder().start();
    await settle();
    final id = state().sessionId!;
    repo.frames.add(frameAt(0));
    await settle();
    container.dispose();
    await settle();
    final session = (await SessionStore(() async => dir).load(id))!;
    expect(session.points, hasLength(1));
    expect(session.summary.interrupted, isFalse);
  });
}

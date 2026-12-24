import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/domain/enums/telemetry_issue.dart';
import 'package:naviscope/state/providers.dart';
import 'package:naviscope/state/telemetry_notifier.dart';

import 'fakes.dart';

Future<void> settle() => Future<void>.delayed(const Duration(milliseconds: 5));

void main() {
  final binding = TestWidgetsFlutterBinding.ensureInitialized();
  late FakeRepository repo;
  late ProviderContainer container;

  void lifecycle(AppLifecycleState state) =>
      binding.handleAppLifecycleStateChanged(state);

  setUp(() {
    lifecycle(AppLifecycleState.resumed);
    repo = FakeRepository();
    container = ProviderContainer(overrides: [
      telemetryRepositoryProvider.overrideWithValue(repo),
    ]);
  });
  tearDown(() {
    container.dispose();
    lifecycle(AppLifecycleState.resumed);
  });

  test('GNSS runs only while something listens', () async {
    expect(repo.running, isFalse);
    final a = container.listen(telemetryStreamProvider, (_, __) {});
    final b = container.listen(latestFrameProvider, (_, __) {});
    await settle();
    expect(repo.running, isTrue);
    a.close();
    await settle();
    expect(repo.running, isTrue);
    b.close();
    await settle();
    expect(repo.running, isFalse);
    expect(repo.frames.hasListener, isFalse);
    expect(repo.issueController.hasListener, isFalse);
  });

  test('GNSS stops in background, the last frame stays', () async {
    container.listen(telemetryStreamProvider, (_, __) {});
    await settle();
    repo.frames.add(frameAt(0));
    await settle();

    lifecycle(AppLifecycleState.inactive);
    expect(repo.running, isTrue, reason: 'a dialog on top is not background');
    lifecycle(AppLifecycleState.hidden);
    lifecycle(AppLifecycleState.paused);
    await settle();
    expect(repo.running, isFalse);
    expect(container.read(telemetryStreamProvider).hasValue, isTrue);

    lifecycle(AppLifecycleState.hidden);
    lifecycle(AppLifecycleState.inactive);
    lifecycle(AppLifecycleState.resumed);
    await settle();
    expect(repo.running, isTrue);
    expect(container.read(telemetryStreamProvider).isLoading, isFalse);
  });

  test('issues surface as typed errors and clear again', () async {
    container.listen(telemetryIssueProvider, (_, __) {});
    await settle();
    repo.issueController.add(TelemetryIssue.locationServicesDisabled);
    await settle();
    expect(container.read(telemetryIssueProvider),
        TelemetryIssue.locationServicesDisabled);

    repo.issueController.add(null);
    await settle();
    expect(container.read(telemetryIssueProvider), isNull);
    expect(container.read(telemetryStreamProvider).isLoading, isTrue);
    expect(repo.running, isTrue);

    repo.frames.add(frameAt(0));
    await settle();
    expect(container.read(telemetryStreamProvider).hasValue, isTrue);
    expect(container.read(telemetryStreamProvider).hasError, isFalse);
  });

  test('frames without a position pass through', () async {
    container.listen(telemetryStreamProvider, (_, __) {});
    container.listen(telemetryHistoryProvider, (_, __) {});
    await settle();
    repo.frames.add(satelliteFrameAt(0));
    await settle();
    final frame = container.read(latestFrameProvider)!;
    expect(frame.location, isNull);
    expect(frame.gnss!.satellites, isNotEmpty);
    final history = container.read(telemetryHistoryProvider.notifier);
    expect(container.read(telemetryHistoryProvider), hasLength(1));
    expect(history.speedHistory, isEmpty);
    expect(history.accuracyHistory, isEmpty);
  });

  test('history keeps one frame per second for 60 seconds', () {
    final history = TelemetryHistoryNotifier();
    addTearDown(history.dispose);
    for (var ms = 0; ms < 100000; ms += 250) {
      history.addFrame(frameAt(ms, accuracy: ms < 99000 ? 4 : null));
    }
    expect(history.speedHistory, hasLength(60));
    // Missing values are left out instead of being shown as 100 m.
    expect(history.accuracyHistory, hasLength(59));
    expect(history.accuracyHistory, everyElement(4));
    expect(history.cn0History, isEmpty);
  });
}

import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/app/theme/app_theme.dart';
import 'package:naviscope/data/sessions/session_store.dart';
import 'package:naviscope/domain/models/recorded_session.dart';
import 'package:naviscope/domain/models/track_point.dart';
import 'package:naviscope/domain/session_stats.dart';
import 'package:naviscope/features/sessions/sessions_screen.dart';
import 'package:naviscope/features/sessions/widgets/recording_button.dart';
import 'package:naviscope/features/sessions/widgets/session_chart.dart';
import 'package:naviscope/features/sessions/widgets/track_map.dart';
import 'package:naviscope/l10n/app_localizations.dart';
import 'package:naviscope/state/providers.dart';

import '../state/fakes.dart';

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

class BlankTiles extends TileProvider {
  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) =>
      MemoryImage(TileProvider.transparentImage);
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

RecordedSession session(String id, {String? name, bool interrupted = false}) {
  final segments = [
    for (var s = 0; s < 2; s++)
      [
        for (var i = 0; i < 900; i++)
          TrackPoint(
            time: t0.add(Duration(seconds: s * 4000 + i)),
            latitude: 41.03 + s * 0.004 + math.sin(i / 200) * 0.004,
            longitude: 28.97 + s * 0.006 + i * 0.00001,
            altitude: 80 + math.sin(i / 90) * 12,
            speed: 3 + math.sin(i / 40) * 2,
            horizontalAccuracy: 4 + math.cos(i / 60).abs() * 6,
            averageCn0: 33.4,
            satellitesUsed: 14,
          ),
      ],
  ];
  return RecordedSession(
    summary: SessionSummary(
      id: id,
      name: name,
      startedAt: t0,
      interrupted: interrupted,
      stats: SessionStats.of(segments),
    ),
    segments: segments,
  );
}

Widget app(
  Widget home, {
  Locale locale = const Locale('en'),
  Map<String, RecordedSession>? sessions,
  RecordingState recording = RecordingState.idle,
}) =>
    ProviderScope(
      overrides: [
        telemetryRepositoryProvider.overrideWithValue(FakeRepository()),
        sessionStoreProvider.overrideWithValue(MemoryStore(sessions ?? {})),
        recordingProvider.overrideWith((ref) => StubRecorder(ref, recording)),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.3)),
          child: child!,
        ),
        home: home,
      ),
    );

void main() {
  setUp(() => TrackMap.debugTileProvider = BlankTiles());
  tearDown(() => TrackMap.debugTileProvider = null);

  // The smallest supported phone; an overflow fails the test.
  void smallPhone(WidgetTester tester) {
    tester.view
      ..devicePixelRatio = 2
      ..physicalSize = const Size(720, 1280);
    addTearDown(tester.view.reset);
  }

  for (final locale in AppLocalizations.supportedLocales) {
    testWidgets('empty state fits ($locale)', (tester) async {
      smallPhone(tester);
      await tester.pumpWidget(app(const SessionsScreen(), locale: locale));
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(locale);
      expect(find.text(l10n.sessionEmptyTitle), findsOneWidget);
      expect(find.text(l10n.recordForegroundNote), findsOneWidget);
    });

    testWidgets('list and detail fit ($locale)', (tester) async {
      smallPhone(tester);
      final l10n = lookupAppLocalizations(locale);
      await tester.pumpWidget(app(
        const SessionsScreen(),
        locale: locale,
        recording: const RecordingState(
            sessionId: 'x',
            elapsed: Duration(hours: 12, minutes: 34, seconds: 56),
            pointCount: 45296,
            distanceMeters: 123456),
        sessions: {
          'a': session('a',
              name: 'A fairly long session name that needs two lines here',
              interrupted: true),
          'b': session('b'),
        },
      ));
      await tester.pumpAndSettle();
      expect(find.text('12:34:56'), findsOneWidget);
      expect(find.text(l10n.sessionInterrupted), findsOneWidget);

      await tester.tap(find.textContaining('A fairly long'));
      await tester.pumpAndSettle();
      expect(find.byType(TrackMap), findsOneWidget);
      expect(find.text('© OpenStreetMap contributors'), findsOneWidget);
      expect(find.byType(SessionChart), findsNWidgets(3));
      expect(find.text(l10n.sessionAltitudeEllipsoid), findsOneWidget);
      expect(find.text('29:58'), findsWidgets);

      await tester.tap(find.byTooltip(l10n.sessionMapExpand));
      await tester.pumpAndSettle();
      expect(find.byType(FlutterMap), findsOneWidget);
      expect(find.text('© OpenStreetMap contributors'), findsOneWidget);
    });
  }

  testWidgets('rename and delete with confirmation', (tester) async {
    smallPhone(tester);
    final sessions = {'a': session('a', name: 'Old')};
    await tester.pumpWidget(app(const SessionsScreen(), sessions: sessions));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('More actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Rename'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'New');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('New'), findsOneWidget);

    Future<void> openDelete() async {
      await tester.tap(find.byTooltip('More actions'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete'));
      await tester.pumpAndSettle();
      expect(find.textContaining('“New”'), findsOneWidget);
    }

    await openDelete();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(sessions, hasLength(1));

    await openDelete();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(sessions, isEmpty);
    expect(find.text('No sessions yet'), findsOneWidget);
  });

  testWidgets('deleting from the detail screen returns to the list',
      (tester) async {
    smallPhone(tester);
    await tester.pumpWidget(app(const SessionsScreen(),
        sessions: {'a': session('a', name: 'Walk')}));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Walk'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('More actions'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(find.text('Recorded sessions'), findsOneWidget);
    expect(find.text('No sessions yet'), findsOneWidget);
  });

  testWidgets('recording button toggles and is accessible', (tester) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(app(Scaffold(
        appBar: AppBar(actions: const [RecordingButton()]))));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Start recording'), findsOneWidget);
    final size = tester.getSize(find.byType(RecordingButton));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));

    await tester.tap(find.byType(RecordingButton));
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('Stop recording, 0:00 elapsed'),
        findsOneWidget);
    expect(find.textContaining('Recording started'), findsOneWidget);

    await tester.tap(find.byType(RecordingButton));
    await tester.pumpAndSettle();
    expect(find.textContaining('nothing was saved'), findsOneWidget);
    semantics.dispose();
  });

  test('niceStep', () {
    expect(niceStep(0.33), closeTo(0.5, 1e-9));
    expect(niceStep(1), 1);
    expect(niceStep(7), 10);
    expect(niceStep(34), closeTo(50, 1e-9));
  });
}

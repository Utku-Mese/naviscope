import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../data/sessions/session_store.dart';
import '../domain/models/telemetry_frame.dart';
import '../domain/models/track_point.dart';
import '../domain/session_stats.dart';
import 'providers.dart';

/// Live state of the session recorder.
class RecordingState {
  /// Null while nothing is being recorded.
  final String? sessionId;

  /// Recorded time without the pauses in background.
  final Duration elapsed;
  final int pointCount;
  final double distanceMeters;

  /// A start or stop is in progress; ignore further taps.
  final bool isBusy;

  const RecordingState({
    this.sessionId,
    this.elapsed = Duration.zero,
    this.pointCount = 0,
    this.distanceMeters = 0,
    this.isBusy = false,
  });

  static const idle = RecordingState();

  bool get isRecording => sessionId != null;

  RecordingState copyWith({
    Duration? elapsed,
    int? pointCount,
    double? distanceMeters,
    bool? isBusy,
  }) =>
      RecordingState(
        sessionId: sessionId,
        elapsed: elapsed ?? this.elapsed,
        pointCount: pointCount ?? this.pointCount,
        distanceMeters: distanceMeters ?? this.distanceMeters,
        isBusy: isBusy ?? this.isBusy,
      );
}

enum RecordingStopResult { saved, nothingRecorded, notRecording }

/// Keeps the display on. Replaceable in tests.
class ScreenAwake {
  const ScreenAwake();

  Future<bool> isEnabled() => WakelockPlus.enabled;
  Future<void> set({required bool enabled}) =>
      WakelockPlus.toggle(enable: enabled);
}

final screenAwakeProvider = Provider<ScreenAwake>((ref) => const ScreenAwake());

/// Records valid positions, at most one per second, while the app is visible.
///
/// There is deliberately no background recording: GNSS stops when the app is
/// hidden, and the track continues in a new segment afterwards.
class RecordingNotifier extends StateNotifier<RecordingState> {
  RecordingNotifier(this._ref) : super(RecordingState.idle) {
    _ref.listen<bool>(appForegroundProvider,
        (_, foreground) => foreground ? _resume() : _pause());
  }

  final Ref _ref;
  final _clock = Stopwatch();
  SessionWriter? _writer;
  SessionStatsBuilder _stats = SessionStatsBuilder();
  ProviderSubscription<AsyncValue<TelemetryFrame>>? _telemetry;
  Timer? _ticker;
  DateTime? _lastFixTime;
  DateTime? _lastCapturedAt;
  int _unflushed = 0;
  bool _breakPending = false;
  bool _screenWasAwake = false;
  bool _writeFailed = false;

  static const _flushEveryPoints = 10;

  /// One point per second, with some room for the jitter of a 1 Hz receiver.
  static const _minInterval = Duration(milliseconds: 900);

  /// Returns false when the session file cannot be created.
  Future<bool> start() async {
    if (state.isRecording || state.isBusy) return state.isRecording;
    state = state.copyWith(isBusy: true);
    final SessionWriter writer;
    try {
      writer = await _ref.read(sessionStoreProvider).create(DateTime.now());
    } catch (_) {
      if (mounted) state = RecordingState.idle;
      return false;
    }
    if (!mounted) {
      await _quietly(writer.finish(DateTime.now()));
      return false;
    }

    _writer = writer;
    _stats = SessionStatsBuilder();
    _lastFixTime = null;
    _lastCapturedAt = null;
    _unflushed = 0;
    _breakPending = false;
    _writeFailed = false;
    _clock.reset();
    state = RecordingState(sessionId: writer.id);

    // Holding this subscription keeps GNSS running even if no screen shows it.
    _telemetry = _ref.container.listen(telemetryStreamProvider, (_, next) {
      final frame = next.valueOrNull;
      if (frame != null && !next.isLoading && !next.hasError) _onFrame(frame);
    });
    _screenWasAwake = await _isScreenAwake();
    if (_writer == writer && _ref.read(appForegroundProvider)) _resume();
    return true;
  }

  Future<RecordingStopResult> stop() async {
    final writer = _writer;
    if (writer == null || state.isBusy) return RecordingStopResult.notRecording;
    state = state.copyWith(isBusy: true);
    _release();
    final store = _ref.read(sessionStoreProvider);
    final hasPoints = _stats.pointCount > 0;
    await _quietly(writer.finish(DateTime.now()));
    if (!hasPoints) await _quietly(store.delete(writer.id));
    if (mounted) state = RecordingState.idle;
    return hasPoints
        ? RecordingStopResult.saved
        : RecordingStopResult.nothingRecorded;
  }

  /// True once after a recording ended because storage could not be written.
  bool consumeWriteFailure() {
    final failed = _writeFailed;
    _writeFailed = false;
    return failed;
  }

  void _onFrame(TelemetryFrame frame) {
    final writer = _writer;
    if (writer == null || !_clock.isRunning) return;
    final point = TrackPoint.fromFrame(frame);
    if (point == null) return;
    // Frames repeat a position while only satellite data changes.
    if (point.time == _lastFixTime) return;
    final capturedAt =
        frame.receivedAt.subtract(frame.locationAge ?? Duration.zero);
    final previous = _lastCapturedAt;
    if (previous != null &&
        capturedAt.difference(previous).abs() < _minInterval) {
      return;
    }
    _lastFixTime = point.time;
    _lastCapturedAt = capturedAt;

    if (_breakPending) {
      _breakPending = false;
      if (_stats.pointCount > 0) {
        _stats.breakSegment();
        _guardWrite(writer, writer.breakSegment());
      }
    }
    _stats.add(point);
    _guardWrite(writer, writer.add(point));
    if (++_unflushed >= _flushEveryPoints) {
      _unflushed = 0;
      _guardWrite(writer, writer.flush());
    }
    state = state.copyWith(
      pointCount: _stats.pointCount,
      distanceMeters: _stats.distanceMeters,
    );
  }

  void _guardWrite(SessionWriter writer, Future<void> write) {
    unawaited(write.catchError((Object _) async {
      if (_writer != writer || _writeFailed || state.isBusy) return;
      _writeFailed = true;
      await stop();
    }));
  }

  void _pause() {
    final writer = _writer;
    if (writer == null || !_clock.isRunning) return;
    _clock.stop();
    _ticker?.cancel();
    _ticker = null;
    _breakPending = true;
    _guardWrite(writer, writer.flush());
    _setScreenAwake(_screenWasAwake);
  }

  void _resume() {
    if (_writer == null || state.isBusy || _clock.isRunning) return;
    _clock.start();
    _ticker = Timer.periodic(const Duration(seconds: 1),
        (_) => state = state.copyWith(elapsed: _clock.elapsed));
    _setScreenAwake(true);
  }

  void _release() {
    _writer = null;
    _clock.stop();
    _ticker?.cancel();
    _ticker = null;
    _telemetry?.close();
    _telemetry = null;
    _setScreenAwake(_screenWasAwake);
  }

  Future<bool> _isScreenAwake() async {
    try {
      return await _ref.read(screenAwakeProvider).isEnabled();
    } catch (_) {
      return false;
    }
  }

  void _setScreenAwake(bool enabled) {
    unawaited(_quietly(_ref.read(screenAwakeProvider).set(enabled: enabled)));
  }

  static Future<void> _quietly(Future<void> operation) async {
    try {
      await operation;
    } catch (_) {}
  }

  @override
  void dispose() {
    final writer = _writer;
    if (writer != null) {
      _writer = null;
      _ticker?.cancel();
      _telemetry?.close();
      unawaited(_quietly(writer.finish(DateTime.now())));
    }
    super.dispose();
  }
}

final recordingProvider =
    StateNotifierProvider<RecordingNotifier, RecordingState>(
        (ref) => RecordingNotifier(ref));

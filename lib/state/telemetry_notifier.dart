import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/telemetry_frame.dart';
import 'providers.dart';

/// Maintains a rolling 60-second history of telemetry frames.
class TelemetryHistoryNotifier
    extends StateNotifier<List<TelemetryFrame>> {
  TelemetryHistoryNotifier() : super([]);

  static const _window = Duration(seconds: 60);

  /// Keeps one frame per second: frames arrive several times a second when
  /// position and satellite updates interleave.
  void addFrame(TelemetryFrame frame) {
    final second = _second(frame);
    final oldest = frame.receivedAt.subtract(_window);
    state = [
      for (final f in state)
        if (f.receivedAt.isAfter(oldest) && _second(f) != second) f,
      frame,
    ];
  }

  static int _second(TelemetryFrame f) =>
      f.receivedAt.millisecondsSinceEpoch ~/ 1000;

  /// Accuracy history in meters, clamped to 0–100. Samples without a value are
  /// skipped here and below, never replaced by a made-up number.
  List<double> get accuracyHistory => [
        for (final f in state)
          if (f.location?.horizontalAccuracy case final double v)
            v.clamp(0.0, 100.0).toDouble(),
      ];

  /// Speed history in km/h.
  List<double> get speedHistory => [
        for (final f in state)
          if (f.location?.speedKmh case final double v)
            v.clamp(0.0, 2000.0).toDouble(),
      ];

  /// Average CN0 history.
  List<double> get cn0History => [
        for (final f in state)
          if (f.gnss?.averageCn0 case final double v) v,
      ];
}

final telemetryHistoryProvider =
    StateNotifierProvider.autoDispose<TelemetryHistoryNotifier,
        List<TelemetryFrame>>((ref) {
  final notifier = TelemetryHistoryNotifier();

  // Subscribe to the live stream and feed the history
  ref.listen<AsyncValue<TelemetryFrame>>(telemetryStreamProvider, (_, next) {
    next.whenData(notifier.addFrame);
  });

  return notifier;
});

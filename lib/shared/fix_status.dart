import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/models/telemetry_frame.dart';
import '../state/providers.dart';

/// Whether the position on screen is current. Means nothing without one.
class FixStatus {
  /// True when the position is a remembered one, or updates have stopped.
  final bool isStale;

  /// Age of a stale position in whole seconds; zero while it is current.
  final Duration age;

  const FixStatus.current()
      : isStale = false,
        age = Duration.zero;

  const FixStatus.stale(this.age) : isStale = true;

  @override
  bool operator ==(Object other) =>
      other is FixStatus && other.isStale == isStale && other.age == age;

  @override
  int get hashCode => Object.hash(isStale, age);
}

/// Decides whether a position is current.
///
/// Android first hands out the last known position, which can be hours old,
/// and keeps repeating it while satellites are being searched for. So a frame
/// arriving does not mean the position in it is new; its fix time has to move.
/// Comparing fix times with each other, rather than with the phone's clock,
/// keeps this working on phones whose clock is wrong. If the platform measures
/// the age of a position itself, that is used instead.
class FixFreshness {
  static const staleAfter = Duration(seconds: 20);

  /// The limit of [TelemetryFrame.isPositionStale].
  static const _knownAgeLimit = Duration(seconds: 10);

  /// When the position was measured, by this phone's clock; only set when the
  /// platform reports the age of positions.
  DateTime? _measuredAt;
  DateTime? _fixTime;
  DateTime? _advancedAt;
  bool _isRemembered = false;

  void addFrame({
    required DateTime fixTime,
    required DateTime receivedAt,
    Duration? age,
  }) {
    _measuredAt = age == null ? null : receivedAt.subtract(age);
    final previous = _fixTime;
    if (previous == null) {
      _isRemembered = receivedAt.difference(fixTime).abs() > staleAfter;
    } else if (fixTime.isAfter(previous)) {
      _isRemembered = false;
    } else {
      return;
    }
    _fixTime = fixTime;
    _advancedAt = receivedAt;
  }

  FixStatus statusAt(DateTime now) {
    final measuredAt = _measuredAt;
    if (measuredAt != null) {
      final age = now.difference(measuredAt);
      return age > _knownAgeLimit
          ? FixStatus.stale(Duration(seconds: age.inSeconds))
          : const FixStatus.current();
    }
    final fixTime = _fixTime;
    if (fixTime == null) return const FixStatus.current();
    final age = now.difference(_isRemembered ? fixTime : _advancedAt!);
    if (!_isRemembered && age <= staleAfter) return const FixStatus.current();
    return FixStatus.stale(Duration(seconds: age.isNegative ? 0 : age.inSeconds));
  }
}

class _FixStatusNotifier extends StateNotifier<FixStatus> {
  _FixStatusNotifier() : super(const FixStatus.current()) {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _update());
  }

  var _freshness = FixFreshness();
  late final Timer _timer;

  void addFrame(TelemetryFrame frame) {
    final location = frame.location;
    if (location == null) {
      // The next position has nothing to do with any earlier one.
      _freshness = FixFreshness();
    } else {
      _freshness.addFrame(
        fixTime: location.timestamp,
        receivedAt: frame.receivedAt,
        age: frame.locationAge,
      );
    }
    _update();
  }

  void _update() => state = _freshness.statusAt(DateTime.now());

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  bool updateShouldNotify(FixStatus old, FixStatus current) => old != current;
}

final fixStatusProvider =
    StateNotifierProvider.autoDispose<_FixStatusNotifier, FixStatus>((ref) {
  final notifier = _FixStatusNotifier();
  ref.listen(telemetryStreamProvider, (_, next) {
    final frame = next.valueOrNull;
    if (frame != null) notifier.addFrame(frame);
  }, fireImmediately: true);
  return notifier;
});

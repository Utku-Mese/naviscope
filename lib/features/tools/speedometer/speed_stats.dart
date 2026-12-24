/// Maximum and time-weighted average of a series of speed readings.
class SpeedStats {
  /// Longer gaps are signal losses: nothing is assumed about the speed there.
  static const _maxGap = Duration(seconds: 10);

  double? _max;
  double _distance = 0;
  double _seconds = 0;
  double? _lastSpeed;
  DateTime? _lastTime;

  /// Highest reading in m/s, or null before the first one.
  double? get max => _max;

  /// Average in m/s, stops included, or null before the first reading.
  double? get average => _seconds > 0 ? _distance / _seconds : _lastSpeed;

  /// Adds a reading. Android repeats a fix with every satellite update, so
  /// readings that are not newer than the last one are ignored.
  void add(double metersPerSecond, DateTime time) {
    if (!metersPerSecond.isFinite || metersPerSecond < 0) return;
    final lastTime = _lastTime;
    final lastSpeed = _lastSpeed;
    if (lastTime != null && !time.isAfter(lastTime)) return;

    if (lastTime != null && lastSpeed != null) {
      final gap = time.difference(lastTime);
      if (gap <= _maxGap) {
        final seconds = gap.inMicroseconds / Duration.microsecondsPerSecond;
        _distance += (lastSpeed + metersPerSecond) / 2 * seconds;
        _seconds += seconds;
      }
    }
    if (_max == null || metersPerSecond > _max!) _max = metersPerSecond;
    _lastSpeed = metersPerSecond;
    _lastTime = time;
  }

  /// Starts over. Readings up to the last known time stay ignored.
  void reset() {
    _max = null;
    _distance = 0;
    _seconds = 0;
    _lastSpeed = null;
  }
}

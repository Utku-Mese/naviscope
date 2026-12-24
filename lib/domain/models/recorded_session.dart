import '../session_stats.dart';
import 'track_point.dart';

/// What the session list needs to know, without loading the track.
class SessionSummary {
  final String id;

  /// Chosen by the user; null means the start time serves as the title.
  final String? name;
  final DateTime startedAt;

  /// The recording ended without a regular stop, e.g. the app was killed.
  final bool interrupted;
  final SessionStats stats;

  const SessionSummary({
    required this.id,
    this.name,
    required this.startedAt,
    this.interrupted = false,
    required this.stats,
  });
}

class RecordedSession {
  final SessionSummary summary;

  /// Uninterrupted stretches. A pause in the background starts a new one.
  final List<List<TrackPoint>> segments;

  const RecordedSession({required this.summary, required this.segments});

  Iterable<TrackPoint> get points => segments.expand((s) => s);
}

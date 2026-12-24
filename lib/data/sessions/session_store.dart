import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import '../../domain/models/recorded_session.dart';
import '../../domain/models/track_point.dart';
import '../../domain/session_stats.dart';
import 'session_codec.dart';

/// Keeps every session in its own append-only file (see [SessionCodec]).
///
/// A small `<id>.meta.json` next to it caches the summary for the list. It is
/// disposable: when missing, damaged or out of date it is rebuilt.
class SessionStore {
  SessionStore(this._resolveDirectory);

  final Future<Directory> Function() _resolveDirectory;
  Future<Directory>? _directory;

  static const _extension = '.jsonl';
  static final _idPattern = RegExp(r'^[0-9]{8}T[0-9]{9}(-[0-9]+)?$');

  Future<Directory> _dir() async {
    try {
      return await (_directory ??=
          _resolveDirectory().then((d) => d.create(recursive: true)));
    } catch (_) {
      _directory = null; // Try again next time.
      rethrow;
    }
  }

  Future<File> _dataFile(String id) async {
    if (!_idPattern.hasMatch(id)) throw ArgumentError.value(id, 'id');
    return File('${(await _dir()).path}/$id$_extension');
  }

  Future<File> _metaFile(String id) async =>
      File('${(await _dir()).path}/$id.meta.json');

  Future<SessionWriter> create(DateTime startedAt) async {
    final start = startedAt.toUtc();
    final base = start
        .toIso8601String()
        .replaceAll(RegExp(r'[-:.Z]'), '')
        .substring(0, 18);
    var id = base;
    var file = await _dataFile(id);
    for (var n = 2; await file.exists(); n++) {
      id = '$base-$n';
      file = await _dataFile(id);
    }
    final raf = await file.open(mode: FileMode.append);
    final writer = SessionWriter._(id, start, raf);
    try {
      await writer._append(SessionCodec.header(start));
      await writer.flush();
    } catch (_) {
      await writer._closeQuietly();
      if (await file.exists()) await file.delete();
      rethrow;
    }
    return writer;
  }

  /// Sessions with at least one point, newest first. [activeId] is the one
  /// being recorded; it is left out and never touched.
  Future<List<SessionSummary>> list({String? activeId}) async {
    final result = <SessionSummary>[];
    await for (final entry in (await _dir()).list()) {
      final fileName = entry.uri.pathSegments.last;
      if (entry is! File || !fileName.endsWith(_extension)) continue;
      final id = fileName.substring(0, fileName.length - _extension.length);
      if (id == activeId || !_idPattern.hasMatch(id)) continue;
      try {
        final summary =
            await _readMeta(id) ?? (await _loadAndCache(id)).summary;
        if (summary.stats.pointCount > 0) result.add(summary);
      } on FileSystemException {
        // One unreadable file must not hide the others.
      }
    }
    result.sort((a, b) => b.startedAt.compareTo(a.startedAt));
    return result;
  }

  /// Returns null when the session no longer exists.
  Future<RecordedSession?> load(String id) async {
    if (!await (await _dataFile(id)).exists()) return null;
    return _loadAndCache(id);
  }

  /// An empty name restores the default title.
  Future<void> rename(String id, String name) async {
    final trimmed = name.trim();
    final file = await _dataFile(id);
    final raf = await file.open(mode: FileMode.append);
    try {
      // After a crash the last line may lack its line break.
      await raf.writeString(
          '\n${SessionCodec.name(trimmed.isEmpty ? null : trimmed)}\n');
      await raf.flush();
    } finally {
      await raf.close();
    }
    await _loadAndCache(id);
  }

  Future<void> delete(String id) async {
    for (final file in [await _dataFile(id), await _metaFile(id)]) {
      if (await file.exists()) await file.delete();
    }
  }

  Future<RecordedSession> _loadAndCache(String id) async {
    final bytes = await (await _dataFile(id)).readAsBytes();
    // Long tracks take a noticeable time to parse; keep the UI smooth.
    final session = bytes.length > 64 * 1024
        ? await _decodeInBackground(id, bytes)
        : SessionCodec.decode(id, bytes);
    await _writeMeta(session.summary, bytes.length);
    return session;
  }

  // Static so the closure sent to the isolate captures nothing else.
  static Future<RecordedSession> _decodeInBackground(
          String id, List<int> bytes) =>
      Isolate.run(() => SessionCodec.decode(id, bytes));

  Future<SessionSummary?> _readMeta(String id) async {
    try {
      final json = jsonDecode(await (await _metaFile(id)).readAsString())
          as Map<String, dynamic>;
      final size = await (await _dataFile(id)).length();
      if (json['v'] != 1 || json['size'] != size) return null;
      return SessionSummary(
        id: id,
        name: json['name'] as String?,
        startedAt: DateTime.fromMillisecondsSinceEpoch(json['start'] as int,
            isUtc: true),
        interrupted: json['interrupted'] as bool,
        stats: SessionStats.fromJson(json['stats'] as Map<String, dynamic>),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _writeMeta(SessionSummary summary, int size) async {
    try {
      await (await _metaFile(summary.id)).writeAsString(jsonEncode({
        'v': 1,
        'size': size,
        'name': summary.name,
        'start': summary.startedAt.millisecondsSinceEpoch,
        'interrupted': summary.interrupted,
        'stats': summary.stats.toJson(),
      }));
    } catch (_) {
      // Only a cache.
    }
  }
}

/// Appends to the file of a running session.
class SessionWriter {
  SessionWriter._(this.id, this.startedAt, this._file);

  final String id;
  final DateTime startedAt;
  final RandomAccessFile _file;

  // RandomAccessFile allows one operation at a time.
  Future<void> _tail = Future.value();
  bool _closed = false;

  Future<void> _append(String line) =>
      _enqueue(() => _file.writeString('$line\n'));

  Future<void> _enqueue(Future<void> Function() operation) {
    if (_closed) return Future.value();
    final result = _tail.then((_) => operation());
    _tail = result.then<void>((_) {}, onError: (_) {});
    return result;
  }

  /// Hands the point to the operating system, which keeps it even if the app
  /// is killed right afterwards.
  Future<void> add(TrackPoint point) => _append(SessionCodec.point(point));

  Future<void> breakSegment() => _append(SessionCodec.segmentBreak());

  /// Forces the data onto the storage, so it also survives a power loss.
  Future<void> flush() => _enqueue(() => _file.flush());

  Future<void> finish(DateTime at) async {
    try {
      await _append(SessionCodec.end(at));
      await flush();
    } finally {
      await _closeQuietly();
    }
  }

  Future<void> _closeQuietly() async {
    if (_closed) return;
    _closed = true;
    await _tail;
    try {
      await _file.close();
    } catch (_) {}
  }
}

import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';

import '../data/sessions/session_store.dart';
import '../domain/models/recorded_session.dart';
import 'recording_notifier.dart';

final sessionStoreProvider = Provider<SessionStore>((ref) {
  return SessionStore(() async {
    final base = await getApplicationSupportDirectory();
    return Directory('${base.path}/sessions');
  });
});

/// Finished sessions, newest first. Reloads when a recording starts or ends.
final sessionListProvider =
    FutureProvider.autoDispose<List<SessionSummary>>((ref) {
  final activeId = ref.watch(recordingProvider.select((s) => s.sessionId));
  return ref.watch(sessionStoreProvider).list(activeId: activeId);
});

final sessionDetailProvider = FutureProvider.autoDispose
    .family<RecordedSession?, String>(
        (ref, id) => ref.watch(sessionStoreProvider).load(id));

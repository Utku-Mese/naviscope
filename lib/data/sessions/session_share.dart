import 'dart:io';
import 'dart:isolate';

import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/models/recorded_session.dart';
import 'session_export.dart';

/// Writes [session] to a temporary file and opens the system share sheet.
Future<void> shareSession(
  RecordedSession session,
  SessionExportFormat format, {
  required String subject,
}) async {
  final directory =
      Directory('${(await getTemporaryDirectory()).path}/session_exports');
  // Earlier exports are not needed once they have been handed over.
  if (await directory.exists()) await directory.delete(recursive: true);
  await directory.create(recursive: true);
  final file = File(
      '${directory.path}/${SessionExport.fileName(session.summary, format)}');
  await file.writeAsString(await _render(session, format), flush: true);
  await SharePlus.instance.share(ShareParams(
    files: [XFile(file.path, mimeType: format.mimeType)],
    subject: subject,
  ));
}

/// Removes the files written for sharing, so that a deleted session leaves no
/// copy behind. share_plus keeps its own copy in the `share_plus` folder.
Future<void> clearSharedSessionFiles({Directory? cache}) async {
  final root = cache ?? await getTemporaryDirectory();
  for (final name in const ['session_exports', 'share_plus']) {
    final directory = Directory('${root.path}/$name');
    if (await directory.exists()) await directory.delete(recursive: true);
  }
}

Future<String> _render(RecordedSession session, SessionExportFormat format) =>
    Isolate.run(() => SessionExport.render(session, format));

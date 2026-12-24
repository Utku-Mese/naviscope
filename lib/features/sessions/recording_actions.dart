import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../state/providers.dart';

/// Starts or stops the recording and tells the user what happened.
Future<void> toggleRecording(BuildContext context, WidgetRef ref) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.maybeOf(context);
  final recorder = ref.read(recordingProvider.notifier);

  final String? message;
  if (ref.read(recordingProvider).isRecording) {
    message = switch (await recorder.stop()) {
      RecordingStopResult.saved => l10n.recordSaved,
      RecordingStopResult.nothingRecorded => l10n.recordNothingRecorded,
      RecordingStopResult.notRecording => null,
    };
  } else {
    message =
        await recorder.start() ? l10n.recordStarted : l10n.recordStartFailed;
  }
  if (message != null) _show(messenger, message);
}

/// Call from `build`. Reports a recording that ended because of a storage
/// error; only the first listener shows the message.
void listenForRecordingFailure(BuildContext context, WidgetRef ref) {
  ref.listen<bool>(recordingProvider.select((s) => s.isRecording),
      (wasRecording, isRecording) {
    if (wasRecording != true || isRecording) return;
    if (!ref.read(recordingProvider.notifier).consumeWriteFailure()) return;
    _show(ScaffoldMessenger.maybeOf(context),
        AppLocalizations.of(context)!.recordWriteFailed);
  });
}

void _show(ScaffoldMessengerState? messenger, String message) {
  messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

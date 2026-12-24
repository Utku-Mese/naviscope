import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../features/settings/settings_notifier.dart';
import '../state/recording_notifier.dart';

final wakelockProvider = Provider<Future<void> Function({required bool enable})>(
  (ref) => WakelockPlus.toggle,
);

final _screenOnReasonsProvider = Provider(
  (ref) => (
    setting: ref.watch(settingsProvider.select((s) => s.keepScreenOn)),
    recording: ref.watch(recordingProvider.select((s) => s.isRecording)),
  ),
);

/// Keeps the screen on while the setting asks for it or a recording runs.
///
/// The recorder switches it on and back by itself, but it cannot know about a
/// change of the setting in the meantime. So this decides again whenever a
/// recording starts or ends.
class KeepScreenOn extends ConsumerStatefulWidget {
  final Widget child;

  const KeepScreenOn({super.key, required this.child});

  @override
  ConsumerState<KeepScreenOn> createState() => _KeepScreenOnState();
}

class _KeepScreenOnState extends ConsumerState<KeepScreenOn> {
  @override
  void initState() {
    super.initState();
    ref.listenManual(
      _screenOnReasonsProvider,
      (previous, reasons) {
        final enable = reasons.setting || reasons.recording;
        // Off is where every start of the app begins.
        if (previous != null || enable) unawaited(_apply(enable));
      },
      fireImmediately: true,
    );
  }

  Future<void> _apply(bool enable) async {
    try {
      await ref.read(wakelockProvider)(enable: enable);
    } catch (_) {
      // Not supported here: the screen follows the system timeout.
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

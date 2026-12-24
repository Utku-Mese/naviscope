import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../features/settings/settings_notifier.dart';

final wakelockProvider = Provider<Future<void> Function({required bool enable})>(
  (ref) => WakelockPlus.toggle,
);

/// Applies the "keep the screen on" setting for as long as it is mounted.
class KeepScreenOn extends ConsumerStatefulWidget {
  final Widget child;

  const KeepScreenOn({super.key, required this.child});

  @override
  ConsumerState<KeepScreenOn> createState() => _KeepScreenOnState();
}

class _KeepScreenOnState extends ConsumerState<KeepScreenOn> {
  bool _isApplied = false;

  @override
  void initState() {
    super.initState();
    ref.listenManual(
      settingsProvider.select((s) => s.keepScreenOn),
      (_, enable) => unawaited(_apply(enable)),
      fireImmediately: true,
    );
  }

  Future<void> _apply(bool enable) async {
    if (enable == _isApplied) return;
    _isApplied = enable;
    try {
      await ref.read(wakelockProvider)(enable: enable);
    } catch (_) {
      // Not supported here: the screen follows the system timeout.
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

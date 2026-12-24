import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// True while the app is visible. A dialog or the notification shade on top
/// (`inactive`) still counts as visible.
class AppForegroundNotifier extends StateNotifier<bool>
    with WidgetsBindingObserver {
  AppForegroundNotifier()
      : super(_isForeground(WidgetsBinding.instance.lifecycleState)) {
    WidgetsBinding.instance.addObserver(this);
  }

  static bool _isForeground(AppLifecycleState? s) => switch (s) {
        null || AppLifecycleState.resumed || AppLifecycleState.inactive => true,
        AppLifecycleState.hidden ||
        AppLifecycleState.paused ||
        AppLifecycleState.detached =>
          false,
      };

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    this.state = _isForeground(state);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}

final appForegroundProvider =
    StateNotifierProvider<AppForegroundNotifier, bool>(
        (ref) => AppForegroundNotifier());

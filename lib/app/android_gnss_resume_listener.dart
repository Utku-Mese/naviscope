import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/channels/gnss_channel.dart';
import '../features/permission/location_access.dart';
import '../state/providers.dart';

/// After the user changes location settings outside the app, re-reads what is
/// allowed and pings native so GNSS can attach to an already open stream.
class AndroidGnssResumeListener extends ConsumerStatefulWidget {
  final Widget child;

  const AndroidGnssResumeListener({super.key, required this.child});

  @override
  ConsumerState<AndroidGnssResumeListener> createState() =>
      _AndroidGnssResumeListenerState();
}

class _AndroidGnssResumeListenerState
    extends ConsumerState<AndroidGnssResumeListener>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_onResumed());
  }

  Future<void> _onResumed() async {
    await ref.read(locationAccessProvider.notifier).refresh();
    if (!mounted || !Platform.isAndroid) return;
    try {
      await GnssChannel.startListening();
    } catch (_) {
      // Without the native plugin there is nothing to wake up.
    }
    if (mounted) ref.invalidate(deviceCapabilitiesProvider);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

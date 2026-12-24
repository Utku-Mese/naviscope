import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/data/providers/android_gnss_provider.dart';
import 'package:naviscope/domain/enums/telemetry_issue.dart';
import 'package:naviscope/domain/models/telemetry_frame.dart';

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('naviscope/gnss');
  late List<String> calls;
  late int opened;
  late int cancelled;
  late StreamController<Map<String, dynamic>> native;
  late AndroidGnssProvider provider;

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  setUp(() {
    calls = [];
    opened = 0;
    cancelled = 0;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.method);
      return null;
    });
    provider = AndroidGnssProvider(rawStream: () {
      opened++;
      native = StreamController(onCancel: () => cancelled++);
      return native.stream;
    });
  });
  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  final location = {'latitude': 41.0, 'longitude': 29.0, 'source': 'gps'};

  test('overlapping starts and stops leave exactly one subscription',
      () async {
    unawaited(provider.startListening());
    unawaited(provider.stopListening());
    await provider.startListening();
    expect(opened - cancelled, 1);
    unawaited(provider.startListening());
    await provider.stopListening();
    expect(opened - cancelled, 0);
  });

  test('starting again asks native to re-check instead of re-subscribing',
      () async {
    await provider.startListening();
    await provider.startListening();
    expect(opened, 1);
    expect(calls, ['startListening']);
  });

  test('frames and statuses are separated, bad frames dropped', () async {
    final frames = <TelemetryFrame>[];
    final issues = <TelemetryIssue?>[];
    provider.telemetryStream.listen(frames.add);
    provider.issues.listen(issues.add);
    await provider.startListening();
    native
      ..add({'status': 'ok'})
      ..add({'location': location, 'gnss': null})
      ..add({'location': {'latitude': double.nan, 'longitude': 0.0}})
      ..add({'gnss': 'junk', 'location': 'junk'})
      ..add({'status': 'locationDisabled'})
      ..add({'status': 'locationDisabled'})
      ..add({'status': 'ok'})
      ..add({'status': 'ok'})
      ..add({'status': 'permissionDenied'})
      ..add({'status': 'noProvider'});
    await settle();
    expect(frames, hasLength(1));
    expect(issues, [
      TelemetryIssue.locationServicesDisabled,
      TelemetryIssue.locationServicesDisabled,
      null,
      TelemetryIssue.permissionDenied,
      TelemetryIssue.noProvider,
    ]);
  });

  test('satellites arrive before the first position and can stop', () async {
    final frames = <TelemetryFrame>[];
    provider.telemetryStream.listen(frames.add);
    await provider.startListening();
    final gnss = {
      'satellites': [
        {'svid': 5, 'constellationType': 1, 'cn0DbHz': 31.0},
      ],
      'fixType': 'searching',
    };
    native
      ..add({'location': null, 'gnss': gnss})
      ..add({'location': location, 'gnss': gnss})
      ..add({'location': null, 'gnss': null});
    await settle();
    expect(frames.map((f) => f.location?.latitude), [null, 41.0, null]);
    expect(frames.map((f) => f.gnss?.satellites.length), [1, 1, null]);
  });

  test('dispose cancels the native stream and blocks a restart', () async {
    await provider.startListening();
    provider.dispose();
    await provider.startListening();
    await provider.stopListening();
    expect(opened, 1);
    expect(cancelled, 1);
  });
}

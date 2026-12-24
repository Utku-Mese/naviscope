import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/data/sessions/session_share.dart';

void main() {
  late Directory cache;

  setUp(() => cache = Directory.systemTemp.createTempSync('naviscope_share'));
  tearDown(() => cache.deleteSync(recursive: true));

  test('clears shared copies and nothing else', () async {
    for (final path in [
      'session_exports/a.gpx',
      'share_plus/a.gpx',
      'fm_cache/tile',
    ]) {
      File('${cache.path}/$path')
        ..createSync(recursive: true)
        ..writeAsStringSync('x');
    }

    await clearSharedSessionFiles(cache: cache);

    expect(
        cache
            .listSync()
            .map((e) => e.uri.pathSegments[e.uri.pathSegments.length - 2]),
        ['fm_cache']);
  });

  test('does nothing when no file was shared', () async {
    await clearSharedSessionFiles(cache: cache);
    expect(cache.listSync(), isEmpty);
  });
}

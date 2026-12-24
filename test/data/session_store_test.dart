import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:naviscope/data/sessions/session_store.dart';
import 'package:naviscope/domain/models/track_point.dart';

final start = DateTime.utc(2026, 3, 4, 5, 6, 7, 89);

TrackPoint point(int second) => TrackPoint(
      time: start.add(Duration(seconds: second)),
      latitude: 41.0 + second * 0.0001,
      longitude: 29.0,
      altitude: 100,
      speed: 11.1,
      horizontalAccuracy: 4,
      satellitesUsed: 9,
      hdop: 0.9,
    );

void main() {
  late Directory dir;
  late SessionStore store;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('naviscope_store');
    store = SessionStore(() async => Directory('${dir.path}/sessions'));
  });
  tearDown(() => dir.delete(recursive: true));

  File dataFile(String id) => File('${dir.path}/sessions/$id.jsonl');
  File metaFile(String id) => File('${dir.path}/sessions/$id.meta.json');

  Future<String> record(int points, {bool finish = true, DateTime? at}) async {
    final writer = await store.create(at ?? start);
    for (var i = 0; i < points; i++) {
      await writer.add(point(i));
    }
    if (finish) await writer.finish(start.add(const Duration(minutes: 1)));
    return writer.id;
  }

  test('stores and loads a finished session', () async {
    final id = await record(5);
    final session = (await store.load(id))!;
    expect(session.summary.startedAt, start);
    expect(session.summary.interrupted, isFalse);
    expect(session.segments, hasLength(1));
    final p = session.segments.single[2];
    expect(p.time, start.add(const Duration(seconds: 2)));
    expect(p.latitude, closeTo(41.0002, 1e-9));
    expect(p.altitude, 100);
    expect(p.altitudeMsl, isNull);
    expect(p.satellitesUsed, 9);
    expect(p.hdop, 0.9);
    expect(session.summary.stats.duration, const Duration(seconds: 4));
  });

  test('segment breaks survive the round trip', () async {
    final writer = await store.create(start);
    await writer.add(point(0));
    await writer.add(point(1));
    await writer.breakSegment();
    await writer.add(point(60));
    await writer.finish(start);
    final session = (await store.load(writer.id))!;
    expect(session.segments.map((s) => s.length), [2, 1]);
    expect(session.summary.stats.duration, const Duration(seconds: 1));
  });

  test('a session cut off in the middle of a line is still readable',
      () async {
    final id = await record(4, finish: false);
    final bytes = await dataFile(id).readAsBytes();
    await dataFile(id).writeAsBytes(bytes.sublist(0, bytes.length - 9));

    final listed = (await store.list()).single;
    expect(listed.interrupted, isTrue);
    expect(listed.stats.pointCount, 3);
    expect((await store.load(id))!.points, hasLength(3));

    // Renaming appends after the damaged line and must not be swallowed.
    await store.rename(id, 'Kurtarılan');
    final renamed = (await store.list()).single;
    expect(renamed.name, 'Kurtarılan');
    expect(renamed.interrupted, isTrue);
    expect(renamed.stats.pointCount, 3);
  });

  test('points reach the file without finish or flush', () async {
    final id = await record(3, finish: false);
    // A second store stands for the app after a restart.
    final other = SessionStore(() async => Directory('${dir.path}/sessions'));
    expect((await other.load(id))!.points, hasLength(3));
  });

  test('damaged header and garbage lines', () async {
    final id = await record(3);
    final lines = await dataFile(id).readAsLines();
    lines[0] = '{"v":1,"sta';
    lines.insert(2, '\u0000\u0000garbage');
    lines.insert(3, '["x",1]');
    await dataFile(id).writeAsString(lines.join('\n'));
    final session = (await store.load(id))!;
    expect(session.points, hasLength(3));
    expect(session.summary.startedAt, point(0).time);
  });

  test('list is newest first and leaves out active and empty sessions',
      () async {
    final old = await record(2);
    final recent = await record(2, at: start.add(const Duration(days: 1)));
    await record(0, at: start.add(const Duration(days: 2)));
    final active = await record(2,
        finish: false, at: start.add(const Duration(days: 3)));
    expect((await store.list(activeId: active)).map((s) => s.id),
        [recent, old]);
    expect(await metaFile(active).exists(), isFalse);
  });

  test('summary cache is rebuilt when damaged or outdated', () async {
    final id = await record(3);
    final first = (await store.list()).single;
    expect(await metaFile(id).exists(), isTrue);
    expect((await store.list()).single.stats.toJson(), first.stats.toJson());

    await metaFile(id).writeAsString('{broken');
    expect((await store.list()).single.stats.pointCount, 3);

    await dataFile(id).writeAsString(
        '[${point(9).time.millisecondsSinceEpoch},41.5,29.0]\n',
        mode: FileMode.append);
    expect((await store.list()).single.stats.pointCount, 4);
  });

  test('rename, reset the name, delete', () async {
    final id = await record(2);
    await store.rename(id, '  Boğaz "turu"\n ');
    expect((await store.list()).single.name, 'Boğaz "turu"');
    expect((await store.load(id))!.summary.interrupted, isFalse);
    await store.rename(id, '   ');
    expect((await store.list()).single.name, isNull);

    await store.delete(id);
    expect(await store.list(), isEmpty);
    expect(await store.load(id), isNull);
    expect(await metaFile(id).exists(), isFalse);
  });

  test('two sessions in the same millisecond do not collide', () async {
    final a = await record(1);
    final b = await record(1);
    expect(a, isNot(b));
    expect(await store.list(), hasLength(2));
  });

  test('ids cannot leave the session directory', () {
    expect(store.load('../secret'), throwsArgumentError);
    expect(store.delete('../secret'), throwsArgumentError);
  });

  test('a long session is parsed completely', () async {
    final id = await record(3000);
    expect(await dataFile(id).length(), greaterThan(64 * 1024));
    expect((await store.load(id))!.points, hasLength(3000));
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/intl.dart';
import 'package:naviscope/data/sessions/session_export.dart';
import 'package:naviscope/domain/models/recorded_session.dart';
import 'package:naviscope/domain/models/track_point.dart';
import 'package:naviscope/domain/session_stats.dart';

RecordedSession session({String? name, bool withMsl = true}) {
  final segments = [
    [
      TrackPoint(
        // Local time on purpose: the export must convert it.
        time: DateTime.utc(2026, 7, 1, 9, 30, 0, 250).toLocal(),
        latitude: 41.0082376,
        longitude: -0.0000001,
        altitude: 87.456,
        altitudeMsl: withMsl ? 50.5 : null,
        speed: 1.234,
        course: 359.96,
        horizontalAccuracy: 3.2,
        verticalAccuracy: 5,
        averageCn0: 34.56,
        satellitesUsed: 11,
        satellitesVisible: 24,
        hdop: 0.876,
      ),
    ],
    [
      TrackPoint(
        time: DateTime.utc(2026, 7, 1, 9, 31),
        latitude: -41,
        longitude: 29,
      ),
    ],
  ];
  return RecordedSession(
    summary: SessionSummary(
      id: '20260701T093000250',
      name: name,
      startedAt: DateTime.utc(2026, 7, 1, 9, 30),
      stats: SessionStats.of(segments),
    ),
    segments: segments,
  );
}

void main() {
  test('GPX point has all elements in schema order', () {
    final gpx = SessionExport.toGpx(session());
    expect(
      gpx,
      contains('<trkpt lat="41.0082376" lon="-0.0000001">'
          '<ele>50.50</ele><time>2026-07-01T09:30:00.250Z</time>'
          '<sat>11</sat><hdop>0.88</hdop>'
          '<extensions><gpxtpx:TrackPointExtension>'
          '<gpxtpx:speed>1.23</gpxtpx:speed>'
          '<gpxtpx:course>360.0</gpxtpx:course>'
          '</gpxtpx:TrackPointExtension></extensions></trkpt>'),
    );
    expect(
        gpx,
        contains('<trkpt lat="-41.0000000" lon="29.0000000">'
            '<time>2026-07-01T09:31:00.000Z</time></trkpt>'));
  });

  test('GPX document structure', () {
    final gpx = SessionExport.toGpx(session());
    expect(gpx, startsWith('<?xml version="1.0" encoding="UTF-8"?>\n<gpx '));
    expect(gpx, contains('version="1.1"'));
    expect(gpx, contains('xmlns="http://www.topografix.com/GPX/1/1"'));
    expect(gpx, contains('<name>Naviscope 2026-07-01 09:30 UTC</name>'));
    expect('<trkseg>'.allMatches(gpx), hasLength(2));
    expect('</trkseg>'.allMatches(gpx), hasLength(2));
    expect(gpx.trimRight(), endsWith('</gpx>'));
  });

  test('elevation falls back to the ellipsoid when sea level is unknown', () {
    expect(SessionExport.toGpx(session(withMsl: false)),
        contains('<ele>87.46</ele>'));
  });

  test('names are escaped', () {
    final gpx =
        SessionExport.toGpx(session(name: 'A&B <"Şile"> \'x\'\u0000\u000B 🛰'));
    expect(
        gpx,
        contains(
            '<name>A&amp;B &lt;&quot;Şile&quot;&gt; &apos;x&apos; 🛰</name>'));
    expect(SessionExport.xmlEscape('a\uD800b'), isNot(contains('\uD800')));
  });

  test('CSV rows', () {
    final lines = SessionExport.toCsv(session()).split('\r\n');
    expect(lines[0], SessionExport.csvHeader);
    expect(
        lines[1],
        '2026-07-01T09:30:00.250Z,1,41.0082376,-0.0000001,87.46,50.50,1.23,'
        '360.0,3.20,5.00,34.6,11,24,0.88');
    expect(lines[2],
        '2026-07-01T09:31:00.000Z,2,-41.0000000,29.0000000,,,,,,,,,,');
    expect(lines[3], isEmpty);
    final columns = SessionExport.csvHeader.split(',').length;
    expect(lines[1].split(','), hasLength(columns));
    expect(lines[2].split(','), hasLength(columns));
  });

  test('decimals do not follow the locale', () {
    final before = SessionExport.toCsv(session());
    Intl.defaultLocale = 'tr';
    addTearDown(() => Intl.defaultLocale = null);
    expect(SessionExport.toCsv(session()), before);
    expect(SessionExport.toGpx(session()), contains('lat="41.0082376"'));
  });

  test('file names', () {
    final s = session(name: '../evil').summary;
    expect(SessionExport.fileName(s, SessionExportFormat.gpx),
        'naviscope_20260701T093000250.gpx');
    expect(SessionExport.fileName(s, SessionExportFormat.csv), endsWith('.csv'));
  });
}

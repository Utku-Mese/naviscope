import '../../domain/models/recorded_session.dart';
import '../../domain/models/track_point.dart';

enum SessionExportFormat {
  gpx('gpx', 'application/gpx+xml'),
  csv('csv', 'text/csv');

  final String extension;
  final String mimeType;

  const SessionExportFormat(this.extension, this.mimeType);
}

/// Renders sessions as GPX 1.1 or CSV. Output never depends on the device
/// locale: times are UTC, decimals use a dot.
class SessionExport {
  SessionExport._();

  static String render(RecordedSession session, SessionExportFormat format) =>
      switch (format) {
        SessionExportFormat.gpx => toGpx(session),
        SessionExportFormat.csv => toCsv(session),
      };

  static String fileName(SessionSummary summary, SessionExportFormat format) =>
      'naviscope_${summary.id}.${format.extension}';

  static String toGpx(RecordedSession session) {
    final summary = session.summary;
    final start = summary.startedAt.toUtc();
    final name = xmlEscape(summary.name ??
        'Naviscope ${start.toIso8601String().substring(0, 16).replaceFirst('T', ' ')} UTC');
    final msl = summary.stats.altitudeIsMsl;
    final out = StringBuffer()
      ..writeln('<?xml version="1.0" encoding="UTF-8"?>')
      ..writeln('<gpx version="1.1" creator="Naviscope"'
          ' xmlns="http://www.topografix.com/GPX/1/1"'
          ' xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"'
          ' xmlns:gpxtpx="http://www.garmin.com/xmlschemas/TrackPointExtension/v2"'
          ' xsi:schemaLocation="http://www.topografix.com/GPX/1/1'
          ' http://www.topografix.com/GPX/1/1/gpx.xsd'
          ' http://www.garmin.com/xmlschemas/TrackPointExtension/v2'
          ' http://www.garmin.com/xmlschemas/TrackPointExtensionv2.xsd">')
      ..writeln('  <metadata>')
      ..writeln('    <name>$name</name>')
      ..writeln('    <time>${_time(start)}</time>')
      ..writeln('  </metadata>')
      ..writeln('  <trk>')
      ..writeln('    <name>$name</name>');
    for (final segment in session.segments) {
      out.writeln('    <trkseg>');
      for (final p in segment) {
        _writePoint(out, p, msl);
      }
      out.writeln('    </trkseg>');
    }
    out
      ..writeln('  </trk>')
      ..writeln('</gpx>');
    return out.toString();
  }

  // The GPX schema fixes the order of the child elements.
  static void _writePoint(StringBuffer out, TrackPoint p, bool msl) {
    out.write('      <trkpt lat="${p.latitude.toStringAsFixed(7)}"'
        ' lon="${p.longitude.toStringAsFixed(7)}">');
    final elevation = p.altitudeIn(msl: msl);
    if (elevation != null) {
      out.write('<ele>${elevation.toStringAsFixed(2)}</ele>');
    }
    out.write('<time>${_time(p.time)}</time>');
    if (p.satellitesUsed case final int used) out.write('<sat>$used</sat>');
    if (p.hdop case final double hdop) {
      out.write('<hdop>${hdop.toStringAsFixed(2)}</hdop>');
    }
    final speed = p.speed;
    final course = p.course;
    if (speed != null || course != null) {
      out.write('<extensions><gpxtpx:TrackPointExtension>');
      if (speed != null) {
        out.write('<gpxtpx:speed>${speed.toStringAsFixed(2)}</gpxtpx:speed>');
      }
      if (course != null) {
        out.write(
            '<gpxtpx:course>${course.toStringAsFixed(1)}</gpxtpx:course>');
      }
      out.write('</gpxtpx:TrackPointExtension></extensions>');
    }
    out.writeln('</trkpt>');
  }

  static const csvHeader = 'time_utc,segment,latitude,longitude,'
      'altitude_ellipsoid_m,altitude_msl_m,speed_mps,course_deg,'
      'horizontal_accuracy_m,vertical_accuracy_m,avg_cn0_dbhz,'
      'satellites_used,satellites_visible,hdop';

  static String toCsv(RecordedSession session) {
    final out = StringBuffer()..write('$csvHeader\r\n');
    for (final (index, segment) in session.segments.indexed) {
      for (final p in segment) {
        out.write([
          _time(p.time),
          index + 1,
          p.latitude.toStringAsFixed(7),
          p.longitude.toStringAsFixed(7),
          _number(p.altitude, 2),
          _number(p.altitudeMsl, 2),
          _number(p.speed, 2),
          _number(p.course, 1),
          _number(p.horizontalAccuracy, 2),
          _number(p.verticalAccuracy, 2),
          _number(p.averageCn0, 1),
          p.satellitesUsed ?? '',
          p.satellitesVisible ?? '',
          _number(p.hdop, 2),
        ].join(','));
        out.write('\r\n');
      }
    }
    return out.toString();
  }

  static String _number(double? value, int digits) =>
      value?.toStringAsFixed(digits) ?? '';

  static String _time(DateTime t) => DateTime.fromMillisecondsSinceEpoch(
          t.millisecondsSinceEpoch,
          isUtc: true)
      .toIso8601String();

  /// Escapes markup and drops characters that XML 1.0 does not allow at all.
  static String xmlEscape(String text) {
    final out = StringBuffer();
    for (final rune in text.runes) {
      switch (rune) {
        case 0x26:
          out.write('&amp;');
        case 0x3C:
          out.write('&lt;');
        case 0x3E:
          out.write('&gt;');
        case 0x22:
          out.write('&quot;');
        case 0x27:
          out.write('&apos;');
        case 0x9 || 0xA || 0xD:
          out.writeCharCode(rune);
        case < 0x20 || (>= 0xD800 && <= 0xDFFF) || 0xFFFE || 0xFFFF:
          break;
        default:
          out.writeCharCode(rune);
      }
    }
    return out.toString();
  }
}

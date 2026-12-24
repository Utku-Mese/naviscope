import 'models/track_point.dart';

/// A chart sample: recorded seconds since the start, and the value.
typedef ChartSample = ({double seconds, double value});

/// Turns track segments into drawable series, one per segment.
///
/// Time counts recorded time only, so a pause takes no room on the axis. Long
/// tracks are thinned to about [maxSamples] by keeping the lowest and highest
/// value of every slice, which preserves peaks that averaging would hide.
List<List<ChartSample>> buildChartSeries(
  List<List<TrackPoint>> segments,
  double? Function(TrackPoint) valueOf, {
  int maxSamples = 400,
}) {
  final result = <List<ChartSample>>[];
  var offset = 0.0;
  var total = 0;
  for (final segment in segments) {
    if (segment.isEmpty) continue;
    final start = segment.first.time;
    final samples = <ChartSample>[];
    var last = 0.0;
    for (final p in segment) {
      final seconds = p.time.difference(start).inMilliseconds / 1000;
      if (seconds < last) continue; // The device clock was set back.
      last = seconds;
      final value = valueOf(p);
      if (value == null || !value.isFinite) continue;
      samples.add((seconds: offset + seconds, value: value));
    }
    offset += last;
    total += samples.length;
    if (samples.isNotEmpty) result.add(samples);
  }
  if (total <= maxSamples) return result;
  final slice = (total * 2 / maxSamples).ceil();
  return [for (final samples in result) _thin(samples, slice)];
}

List<ChartSample> _thin(List<ChartSample> samples, int slice) {
  if (samples.length <= 2) return samples;
  final out = <ChartSample>[samples.first];
  for (var i = 1; i < samples.length - 1; i += slice) {
    final end = i + slice < samples.length - 1 ? i + slice : samples.length - 1;
    var low = i;
    var high = i;
    for (var j = i + 1; j < end; j++) {
      if (samples[j].value < samples[low].value) low = j;
      if (samples[j].value > samples[high].value) high = j;
    }
    out.add(samples[low < high ? low : high]);
    if (low != high) out.add(samples[low < high ? high : low]);
  }
  out.add(samples.last);
  return out;
}

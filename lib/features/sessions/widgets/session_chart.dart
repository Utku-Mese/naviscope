import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../domain/chart_series.dart';
import '../../settings/settings_notifier.dart';
import '../../settings/unit_formatter.dart';
import '../session_format.dart';

/// One value over the recorded time. Pauses appear as gaps in the line.
class SessionChart extends ConsumerWidget {
  final String title;
  final List<List<ChartSample>> series;
  final Color color;

  /// Keeps the axis at zero for values that cannot be negative.
  final bool startAtZero;

  const SessionChart({
    super.key,
    required this.title,
    required this.series,
    required this.color,
    this.startAtZero = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final hasData = series.any((s) => s.length > 1);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 16, 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  AppTypography.body.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          if (hasData)
            SizedBox(height: 160, child: _buildChart(context, ref.watch(unitFormatterProvider)))
          else
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(l10n.sessionChartNoData,
                  style: AppTypography.bodySecondary),
            ),
        ],
      ),
    );
  }

  Widget _buildChart(BuildContext context, UnitFormatter formatter) {
    final samples = series.expand((s) => s);
    final low = samples.map((s) => s.value).reduce(math.min);
    final high = samples.map((s) => s.value).reduce(math.max);
    final maxX = samples.map((s) => s.seconds).reduce(math.max);
    // At least one unit of range, so noise on a flat line stays flat.
    final step = niceStep(math.max(high - (startAtZero ? 0 : low), 1) / 3);
    final minY = startAtZero ? 0.0 : (low / step).floor() * step;
    final maxY = math.max((high / step).ceil() * step, minY + step);

    final axisStyle = AppTypography.monoSmall;
    final scaler = MediaQuery.textScalerOf(context);
    final digits = step < 1 ? 1 : 0;

    return LineChart(
      duration: Duration.zero,
      LineChartData(
        minX: 0,
        maxX: math.max(maxX, 1),
        minY: minY,
        maxY: maxY,
        clipData: const FlClipData.all(),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          drawVerticalLine: false,
          horizontalInterval: step,
          getDrawingHorizontalLine: (_) =>
              const FlLine(color: AppColors.border, strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: step,
              reservedSize: scaler.scale(38),
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                child: Text(formatter.number(value, decimals: digits),
                    style: axisStyle, maxLines: 1),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: math.max(maxX, 1) / 3,
              reservedSize: scaler.scale(24),
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                fitInside: SideTitleFitInsideData.fromTitleMeta(meta,
                    distanceFromEdge: 0),
                child: Text(
                    formatElapsed(Duration(seconds: value.round())),
                    style: axisStyle,
                    maxLines: 1),
              ),
            ),
          ),
        ),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            fitInsideHorizontally: true,
            fitInsideVertically: true,
            getTooltipColor: (_) => AppColors.surfaceHighest,
            getTooltipItems: (spots) => [
              for (final spot in spots)
                LineTooltipItem(
                  '${formatter.number(spot.y, decimals: 1)}\n'
                  '${formatElapsed(Duration(seconds: spot.x.round()))}',
                  AppTypography.denseValue,
                ),
            ],
          ),
        ),
        lineBarsData: [
          for (final segment in series)
            LineChartBarData(
              spots: [for (final s in segment) FlSpot(s.seconds, s.value)],
              color: color,
              barWidth: 1.8,
              dotData: FlDotData(show: segment.length == 1),
              belowBarData: BarAreaData(
                show: true,
                color: color.withValues(alpha: 0.1),
              ),
            ),
        ],
      ),
    );
  }
}

/// Rounds up to 1, 2 or 5 times a power of ten.
double niceStep(double raw) {
  final magnitude =
      math.pow(10, (math.log(raw) / math.ln10).floor()).toDouble();
  final fraction = raw / magnitude;
  final nice = fraction <= 1
      ? 1
      : fraction <= 2
          ? 2
          : fraction <= 5
              ? 5
              : 10;
  return nice * magnitude;
}

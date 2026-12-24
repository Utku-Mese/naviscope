import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../domain/chart_series.dart';
import '../../domain/models/recorded_session.dart';
import '../../domain/models/track_point.dart';
import '../../state/providers.dart';
import '../settings/settings_notifier.dart';
import '../settings/unit_formatter.dart';
import 'session_actions.dart';
import 'session_format.dart';
import 'widgets/session_chart.dart';
import 'widgets/track_map.dart';

class SessionDetailScreen extends ConsumerWidget {
  /// Summary from the list, shown until the track is loaded.
  final SessionSummary session;

  const SessionDetailScreen({super.key, required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final detail = ref.watch(sessionDetailProvider(session.id));
    final summary = detail.valueOrNull?.summary ?? session;

    return Scaffold(
      appBar: AppBar(
        title: Text(sessionTitle(summary, l10n),
            maxLines: 1, overflow: TextOverflow.ellipsis),
        actions: [
          SessionMenu(
            session: summary,
            onDeleted: () {
              if (context.mounted) Navigator.of(context).pop();
            },
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: detail.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => _Failed(
              onRetry: () => ref.invalidate(sessionDetailProvider(session.id))),
          data: (loaded) => loaded == null
              ? _Failed(
                  onRetry: () =>
                      ref.invalidate(sessionDetailProvider(session.id)))
              : _Detail(session: loaded),
        ),
      ),
    );
  }
}

class _Failed extends StatelessWidget {
  final VoidCallback onRetry;

  const _Failed({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.sessionLoadFailed,
                style: AppTypography.bodySecondary,
                textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onRetry, child: Text(l10n.sessionRetry)),
          ],
        ),
      ),
    );
  }
}

class _Detail extends ConsumerWidget {
  final RecordedSession session;

  const _Detail({required this.session});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final formatter = ref.watch(unitFormatterProvider);
    double? speed(double? v) => v == null ? null : formatter.speedValue(v);
    double? length(double? v) => v == null ? null : formatter.lengthValue(v);
    final l10n = AppLocalizations.of(context)!;
    final summary = session.summary;
    final stats = summary.stats;
    final segments = session.segments;
    final hasAltitude = stats.minAltitude != null;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 12,
            children: [
              Text(formatSessionDate(summary.startedAt, l10n),
                  style: AppTypography.bodySecondary),
              if (summary.interrupted)
                Text(l10n.sessionInterrupted,
                    style: AppTypography.bodySecondary
                        .copyWith(color: AppColors.warningAmber)),
            ],
          ),
          const SizedBox(height: 10),
          _MapPreview(
              title: sessionTitle(summary, l10n), segments: segments),
          const SizedBox(height: 12),
          _StatGrid(summary: summary, formatter: formatter),
          if (hasAltitude) ...[
            const SizedBox(height: 8),
            Text(
              stats.altitudeIsMsl
                  ? l10n.sessionAltitudeMsl
                  : l10n.sessionAltitudeEllipsoid,
              style: AppTypography.caption
                  .copyWith(color: AppColors.textSecondary),
            ),
          ],
          const SizedBox(height: 16),
          SessionChart(
            title: l10n.sessionChartSpeed(formatter.speedUnit),
            series: buildChartSeries(segments, (p) => speed(p.speed)),
            color: AppColors.accentCyan,
          ),
          const SizedBox(height: 10),
          SessionChart(
            title: l10n.sessionChartAltitude(formatter.lengthUnit),
            series: buildChartSeries(
                segments, (p) => length(p.altitudeIn(msl: stats.altitudeIsMsl))),
            color: AppColors.accentGreen,
            startAtZero: false,
          ),
          const SizedBox(height: 10),
          SessionChart(
            title: l10n.sessionChartAccuracy(formatter.lengthUnit),
            series: buildChartSeries(segments, (p) => length(p.horizontalAccuracy)),
            color: AppColors.warningAmber,
          ),
        ],
      ),
    );
  }
}

/// Static preview, so dragging over it scrolls the page.
class _MapPreview extends StatelessWidget {
  final String title;
  final List<List<TrackPoint>> segments;

  const _MapPreview({required this.title, required this.segments});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 240,
        child: Stack(
          children: [
            Positioned.fill(
                child: TrackMap(segments: segments, interactive: false)),
            Positioned(
              top: 4,
              right: 4,
              child: IconButton.filled(
                tooltip: l10n.sessionMapExpand,
                style: IconButton.styleFrom(
                  minimumSize: const Size(48, 48),
                  backgroundColor: AppColors.surfaceElevated,
                  foregroundColor: AppColors.textPrimary,
                ),
                onPressed: () =>
                    Navigator.of(context).push(MaterialPageRoute<void>(
                  builder: (_) => Scaffold(
                    appBar: AppBar(
                        title: Text(title,
                            maxLines: 1, overflow: TextOverflow.ellipsis)),
                    body: SafeArea(
                        top: false, child: TrackMap(segments: segments)),
                  ),
                )),
                icon: const Icon(Icons.open_in_full, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatGrid extends StatelessWidget {
  final SessionSummary summary;

  final UnitFormatter formatter;

  const _StatGrid({required this.summary, required this.formatter});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final stats = summary.stats;
    final cn0 = stats.averageCn0;
    final satellites = stats.averageSatellitesUsed;
    _Stat measured(String label, Measurement m) =>
        _Stat(label, m.value, m.isMissing ? null : m.unit);

    final tiles = [
      measured(l10n.sessionDistance, formatter.distance(stats.distanceMeters)),
      _Stat(l10n.sessionDuration, formatElapsed(stats.duration)),
      measured(l10n.sessionAvgSpeed, formatter.speed(stats.averageSpeed)),
      measured(l10n.sessionMaxSpeed, formatter.speed(stats.maxSpeed)),
      measured(l10n.sessionMinAltitude, formatter.altitude(stats.minAltitude)),
      measured(l10n.sessionMaxAltitude, formatter.altitude(stats.maxAltitude)),
      measured(
          l10n.sessionAvgAccuracy, formatter.accuracy(stats.averageAccuracy)),
      measured(
          l10n.sessionBestAccuracy, formatter.accuracy(stats.bestAccuracy)),
      cn0 == null
          ? _Stat(l10n.sessionAvgCn0, l10n.emDash)
          : _Stat(l10n.sessionAvgCn0, formatter.number(cn0, decimals: 1),
              l10n.cn0Unit),
      _Stat(
          l10n.sessionAvgSatellites,
          satellites == null
              ? l10n.emDash
              : formatter.number(satellites, decimals: 1)),
    ];

    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tiles[i]),
                const SizedBox(width: 8),
                Expanded(child: tiles[i + 1]),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  final String? unit;

  const _Stat(this.label, this.value, [this.unit]);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: AppTypography.caption
                  .copyWith(color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Text.rich(
            TextSpan(
              text: value,
              style: AppTypography.secondaryValue,
              children: [
                if (unit != null)
                  TextSpan(text: ' $unit', style: AppTypography.unit),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

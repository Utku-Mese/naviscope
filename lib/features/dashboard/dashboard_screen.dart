import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_typography.dart';
import '../../domain/enums/gnss_capability_level.dart';
import '../../domain/enums/gnss_fix_type.dart';
import '../../domain/models/location_sample.dart';
import '../../domain/models/telemetry_frame.dart';
import '../../l10n/extensions/gnss_fix_type_l10n.dart';
import '../../shared/age_text.dart';
import '../../shared/altitude.dart';
import '../../shared/fix_status.dart';
import '../../shared/layout.dart';
import '../../shared/widgets/app_card.dart';
import '../../shared/widgets/constellation_donut.dart';
import '../../shared/widgets/live_indicator.dart';
import '../../shared/widgets/sparkline_chart.dart';
import '../../shared/widgets/stat_card.dart';
import '../../shared/widgets/status_banner.dart';
import '../../shared/widgets/telemetry_state_view.dart';
import '../../state/providers.dart';
import '../../state/telemetry_notifier.dart';
import '../permission/location_access.dart';
import '../sessions/widgets/recording_button.dart';
import '../settings/settings_notifier.dart';
import '../settings/unit_formatter.dart';
import '../tools/geo/coordinate_format.dart';
import 'widgets/fix_quality_badge.dart';
import 'widgets/hero_position_card.dart';
import 'widgets/metric_grid.dart';
import 'widgets/satellite_summary_strip.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final frame = ref.watch(usableFrameProvider);
    final hasSatellites = frame?.gnss?.satellites.isNotEmpty ?? false;
    final isLive = frame?.location != null &&
        !ref.watch(fixStatusProvider.select((s) => s.isStale));

    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            children: [
              Text(l10n.brandNaviscope),
              const SizedBox(width: 10),
              if (frame != null)
                LiveIndicator(
                  isLive: isLive,
                  label: isLive ? null : l10n.staleLabel,
                ),
            ],
          ),
        ),
        actions: const [RecordingButton(), SizedBox(width: 8)],
      ),
      body: frame != null && (frame.location != null || hasSatellites)
          ? _LiveDashboard(frame: frame)
          : const TelemetryStateView(),
    );
  }
}

class _LiveDashboard extends ConsumerWidget {
  final TelemetryFrame frame;

  const _LiveDashboard({required this.frame});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final caps = ref.watch(deviceCapabilitiesProvider).valueOrNull;
    final access = ref.watch(locationAccessProvider);
    final history = ref.watch(telemetryHistoryProvider);
    final formatter = ref.watch(unitFormatterProvider);
    final coordinateFormat =
        ref.watch(settingsProvider.select((s) => s.coordinateFormat));
    final fixStatus = ref.watch(fixStatusProvider);

    final location = frame.location;
    final gnss = frame.gnss;
    final isLive = location != null && !fixStatus.isStale;

    return ListView(
      padding: pagePadding(context),
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            _statusBanner(l10n, caps?.gnssLevel, fixStatus),
            if (gnss != null)
              FixQualityBadge(
                fixType: isLive ? gnss.fixType : GnssFixType.searching,
                qualityScore:
                    isLive && gnss.fixType.hasFix ? gnss.qualityScore : null,
              ),
          ],
        ),
        const SizedBox(height: 14),
        if (access?.permission == LocationPermissionLevel.approximate) ...[
          const _PreciseLocationCard(),
          const SizedBox(height: 10),
        ],
        if (location == null)
          const _WaitingForPositionCard()
        else
          ..._position(l10n, location, fixStatus, formatter, coordinateFormat),
        if (gnss != null && gnss.satellites.isNotEmpty) ...[
          const SizedBox(height: 10),
          SatelliteSummaryStrip(gnss: gnss, hasCurrentFix: isLive),
          const SizedBox(height: 10),
          ConstellationDonut(gnss: gnss),
        ] else if (caps?.gnssLevel.isIosLimited == true) ...[
          const SizedBox(height: 10),
          AppCard(
            child: Text(l10n.iosSatelliteNote, style: AppTypography.caption),
          ),
        ],
        ..._charts(l10n, history, formatter),
      ],
    );
  }

  List<Widget> _position(
    AppLocalizations l10n,
    LocationSample location,
    FixStatus status,
    UnitFormatter formatter,
    CoordinateFormat coordinateFormat,
  ) {
    final isLive = !status.isStale;
    final altitude = formatter.altitude(location.bestAltitude);
    return [
      HeroPositionCard(
        latitude: location.latitude,
        longitude: location.longitude,
        format: coordinateFormat,
        isLive: isLive,
      ),
      const SizedBox(height: 10),
      StatCard(
        label: l10n.dashAltitude,
        value: altitude.value,
        unit: altitude.isMissing ? null : altitude.unit,
        isLive: isLive && !altitude.isMissing,
        subLabel: altitude.isMissing
            ? null
            : location.altitudeMsl != null
                ? l10n.dashAltitudeMslNote
                : l10n.dashAltitudeNote,
      ),
      const SizedBox(height: 10),
      MetricGrid(location: location, formatter: formatter, isLive: isLive),
      const SizedBox(height: 10),
      _FixTimeCard(location: location, status: status),
    ];
  }

  Widget _statusBanner(
    AppLocalizations l10n,
    GnssCapabilityLevel? level,
    FixStatus status,
  ) {
    if (frame.location != null && status.isStale) {
      return StatusBanner(
        status: BannerStatus.denied,
        customMessage: l10n.statusStale,
        icon: Icons.history,
      );
    }
    if (frame.location != null && (frame.gnss?.fixType.hasFix ?? false)) {
      return const StatusBanner(status: BannerStatus.live);
    }
    if (level == GnssCapabilityLevel.unavailable) {
      return StatusBanner(
        status: BannerStatus.searching,
        customMessage: l10n.statusNetworkOnly,
        icon: Icons.wifi,
      );
    }
    return const StatusBanner(status: BannerStatus.searching);
  }

  List<Widget> _charts(
    AppLocalizations l10n,
    List<TelemetryFrame> history,
    UnitFormatter formatter,
  ) {
    if (history.length < 5) return const [];

    final accuracy = [
      for (final f in history)
        if (f.location?.horizontalAccuracy != null)
          formatter.lengthValue(f.location!.horizontalAccuracy!),
    ];
    final speed = [
      for (final f in history)
        if (f.location?.speed != null) formatter.speedValue(f.location!.speed!),
    ];
    final cn0 = [
      for (final f in history)
        if (f.gnss?.averageVisibleCn0 case final double cn0) cn0,
    ];

    return [
      if (accuracy.length >= 2) ...[
        const SizedBox(height: 10),
        SparklineChart(
          values: accuracy,
          label: l10n.dashSparkAccuracy,
          latestText:
              '${formatter.number(accuracy.last, decimals: 1)} ${formatter.lengthUnit}',
          color: AppColors.accentCyan,
          maxY: formatter.lengthValue(50),
        ),
      ],
      if (speed.length >= 2) ...[
        const SizedBox(height: 10),
        SparklineChart(
          values: speed,
          label: l10n.dashSparkSpeed,
          latestText:
              '${formatter.number(speed.last, decimals: 1)} ${formatter.speedUnit}',
          color: AppColors.chartViolet,
          maxY: formatter.speedValue(60 / 3.6),
        ),
      ],
      if (cn0.length >= 2) ...[
        const SizedBox(height: 10),
        SparklineChart(
          values: cn0,
          label: l10n.dashSparkCn0,
          latestText:
              '${formatter.number(cn0.last, decimals: 1)} ${l10n.cn0Unit}',
          color: AppColors.accentGreen,
          maxY: 50,
        ),
      ],
    ];
  }
}

/// Explains why satellites are missing when only approximate location is
/// allowed.
class _PreciseLocationCard extends ConsumerWidget {
  const _PreciseLocationCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      borderColor: AppColors.warningAmber.withValues(alpha: 0.4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.statePreciseTitle,
            style: AppTypography.screenTitle
                .copyWith(color: AppColors.warningAmber),
          ),
          const SizedBox(height: 6),
          Text(l10n.statePreciseBody, style: AppTypography.bodySecondary),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed:
                ref.read(locationAccessProvider.notifier).requestPrecise,
            child: Text(l10n.statePreciseAction),
          ),
        ],
      ),
    );
  }
}

/// Takes the place of all position values until there is a position. The
/// satellites below it are live already.
class _WaitingForPositionCard extends StatelessWidget {
  const _WaitingForPositionCard();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.stateSearchingTitle, style: AppTypography.screenTitle),
          const SizedBox(height: 6),
          Text(l10n.stateSearchingBody, style: AppTypography.bodySecondary),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () => context.push('/learn'),
            child: Text(l10n.stateSearchingAction),
          ),
        ],
      ),
    );
  }
}

class _FixTimeCard extends StatelessWidget {
  final LocationSample location;
  final FixStatus status;

  const _FixTimeCard({required this.location, required this.status});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final utc = location.timestamp.toUtc();
    final local = location.timestamp.toLocal();

    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          const Icon(Icons.schedule_outlined,
              size: 18, color: AppColors.textTertiary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${DateFormat('yyyy-MM-dd HH:mm:ss').format(utc)}'
                  '${l10n.timestampUtcSuffix}',
                  style: AppTypography.denseValue,
                ),
                Text(
                  l10n.dashLocalTime(
                    DateFormat('HH:mm:ss').format(local),
                    utcOffsetText(local.timeZoneOffset),
                  ),
                  style: AppTypography.caption,
                ),
                Text(
                  l10n.dashSource(location.source.localizedName(l10n)),
                  style: AppTypography.caption,
                ),
                if (status.isStale)
                  Text(
                    l10n.dashLastFixAge(ageText(l10n, status.age)),
                    style: AppTypography.caption
                        .copyWith(color: AppColors.warningAmber),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "UTC+03:00" for three hours ahead.
String utcOffsetText(Duration offset) {
  final minutes = offset.inMinutes.abs();
  final hh = (minutes ~/ 60).toString().padLeft(2, '0');
  final mm = (minutes % 60).toString().padLeft(2, '0');
  return 'UTC${offset.isNegative ? '-' : '+'}$hh:$mm';
}

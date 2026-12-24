import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../domain/models/telemetry_frame.dart';
import '../../../shared/fix_status.dart';
import '../../../shared/layout.dart';
import '../../../shared/widgets/stat_card.dart';
import '../../../shared/widgets/state_view.dart';
import '../../../state/providers.dart';
import '../../permission/location_gate.dart';
import '../../settings/settings_notifier.dart';
import '../../settings/unit_formatter.dart';
import 'speed_stats.dart';

class SpeedometerScreen extends StatelessWidget {
  const SpeedometerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LocationGate(
      title: AppLocalizations.of(context)!.speedometerTitle,
      child: const _Speedometer(),
    );
  }
}

class _Speedometer extends ConsumerStatefulWidget {
  const _Speedometer();

  @override
  ConsumerState<_Speedometer> createState() => _SpeedometerState();
}

class _SpeedometerState extends ConsumerState<_Speedometer> {
  final _stats = SpeedStats();

  @override
  void initState() {
    super.initState();
    ref.listenManual(
      telemetryStreamProvider,
      (_, next) => _addFrame(next.valueOrNull),
      fireImmediately: true,
    );
  }

  void _addFrame(TelemetryFrame? frame) {
    final speed = frame?.location.speed;
    // A remembered fix can carry the speed of an earlier trip.
    if (speed == null || ref.read(fixStatusProvider).isStale) return;
    _stats.add(speed, frame!.location.timestamp);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final frameAsync = ref.watch(telemetryStreamProvider);
    final isStale = ref.watch(fixStatusProvider.select((s) => s.isStale));
    final formatter = ref.watch(unitFormatterProvider);
    final frame = frameAsync.valueOrNull;

    if (frame == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.speedometerTitle)),
        body: frameAsync.hasError
            ? StateView.error(
                context,
                onRetry: () => ref.invalidate(telemetryStreamProvider),
              )
            : StateView.searching(context),
      );
    }

    final speed = isStale ? null : frame.location.speed;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.speedometerTitle),
        actions: [
          IconButton(
            onPressed: () => setState(_stats.reset),
            tooltip: l10n.actionReset,
            icon: const Icon(Icons.restart_alt),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: ListView(
        padding: pagePadding(context),
        children: [
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: _Gauge(speed: speed, formatter: formatter),
            ),
          ),
          if (speed == null) ...[
            Text(
              l10n.speedNoData,
              style: AppTypography.bodySecondary,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
          ],
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _statCard(
                      l10n.speedMaximum, formatter.speed(_stats.max)),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _statCard(
                      l10n.speedAverage, formatter.speed(_stats.average)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(l10n.speedNote, style: AppTypography.caption),
        ],
      ),
    );
  }

  Widget _statCard(String label, Measurement value) => StatCard(
        label: label,
        value: value.value,
        unit: value.isMissing ? null : value.unit,
      );
}

class _Gauge extends StatelessWidget {
  final double? speed;
  final UnitFormatter formatter;

  const _Gauge({required this.speed, required this.formatter});

  @override
  Widget build(BuildContext context) {
    final value = speed == null ? 0.0 : formatter.speedValue(speed!);
    final scale = gaugeScale(value);
    final text = formatter.speed(speed, decimals: value < 9.95 ? 1 : 0);

    return AspectRatio(
      aspectRatio: 1.15,
      child: Semantics(
        label: '$text',
        excludeSemantics: true,
        child: CustomPaint(
          painter: _GaugePainter(fraction: value / scale, scale: scale),
          child: Center(
            child: FractionallySizedBox(
              widthFactor: 0.55,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      text.value,
                      style: AppTypography.heroValue.copyWith(fontSize: 72),
                    ),
                    Text(
                      text.unit,
                      style: AppTypography.unit.copyWith(fontSize: 20),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Full-scale value of the gauge: the first step that leaves headroom.
double gaugeScale(double value) {
  const steps = [20.0, 60.0, 120.0, 200.0, 400.0, 1000.0];
  return steps.firstWhere(
    (step) => value <= step * 0.95,
    orElse: () => (value / 1000).ceil() * 1000.0 + 1000,
  );
}

class _GaugePainter extends CustomPainter {
  static const _start = 150 * math.pi / 180;
  static const _sweep = 240 * math.pi / 180;

  final double fraction;
  final double scale;

  const _GaugePainter({required this.fraction, required this.scale});

  @override
  void paint(Canvas canvas, Size size) {
    final centre = Offset(size.width / 2, size.height * 0.56);
    final radius = math.min(size.width / 2, size.height * 0.56) - 12;
    final arc = Rect.fromCircle(center: centre, radius: radius);
    final track = Paint()
      ..color = AppColors.border
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 12;

    canvas.drawArc(arc, _start, _sweep, false, track);
    if (fraction > 0) {
      canvas.drawArc(
        arc,
        _start,
        _sweep * fraction.clamp(0.0, 1.0),
        false,
        track..color = AppColors.accentCyan,
      );
    }

    for (var i = 0; i <= 4; i++) {
      final angle = _start + _sweep * i / 4;
      final painter = TextPainter(
        text: TextSpan(
          text: (scale * i / 4).toStringAsFixed(0),
          style: AppTypography.monoSmall,
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final position = centre +
          Offset(math.cos(angle), math.sin(angle)) * (radius - 28);
      painter.paint(
        canvas,
        position - Offset(painter.width / 2, painter.height / 2),
      );
      painter.dispose();
    }
  }

  @override
  bool shouldRepaint(_GaugePainter oldDelegate) =>
      oldDelegate.fraction != fraction || oldDelegate.scale != scale;
}

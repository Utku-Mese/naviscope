import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../app/theme/app_colors.dart';
import '../../../app/theme/app_typography.dart';
import '../../../l10n/extensions/direction_l10n.dart';
import '../../../shared/layout.dart';
import '../../../shared/widgets/smooth_rotation.dart';
import '../../../shared/widgets/state_view.dart';
import '../../../state/providers.dart';

class CompassScreen extends ConsumerStatefulWidget {
  const CompassScreen({super.key});

  /// Phones without a magnetometer never send a reading, nor an error.
  static const sensorTimeout = Duration(seconds: 4);

  @override
  ConsumerState<CompassScreen> createState() => _CompassScreenState();
}

class _CompassScreenState extends ConsumerState<CompassScreen> {
  Timer? _timer;
  bool _timedOut = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer(CompassScreen.sensorTimeout, () {
      if (mounted) setState(() => _timedOut = true);
    });
  }

  void _retry() {
    ref.invalidate(compassHeadingStreamProvider);
    setState(() => _timedOut = false);
    _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final reading = ref.watch(compassHeadingStreamProvider);
    final heading = reading.valueOrNull;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.compassTitle)),
      body: heading != null
          ? _Compass(heading: heading)
          : _timedOut || reading.hasError
              ? StateView(
                  icon: Icons.explore_off_outlined,
                  color: AppColors.warningAmber,
                  title: l10n.compassUnavailableTitle,
                  message: l10n.compassUnavailableBody,
                  actionLabel: l10n.actionRetry,
                  onAction: _retry,
                )
              : Center(
                  child: CircularProgressIndicator(
                    semanticsLabel: l10n.compassWaiting,
                  ),
                ),
    );
  }
}

class _Compass extends StatelessWidget {
  final double heading;

  const _Compass({required this.heading});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final degrees = '${heading.round() % 360}';
    final direction = l10n.directionName(heading);

    return ListView(
      padding: pagePadding(context),
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 380),
            child: AspectRatio(
              aspectRatio: 1,
              child: Semantics(
                label: l10n.compassSemantics(degrees, direction),
                excludeSemantics: true,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Positioned.fill(
                      child: SmoothRotation(
                        degrees: -heading,
                        child: CustomPaint(
                          painter: _DialPainter([
                            l10n.cardinalNorth,
                            l10n.cardinalEast,
                            l10n.cardinalSouth,
                            l10n.cardinalWest,
                          ]),
                        ),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.topCenter,
                      child: Icon(Icons.arrow_drop_down,
                          size: 36, color: AppColors.accentCyan),
                    ),
                    FractionallySizedBox(
                      widthFactor: 0.5,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(l10n.compassMagneticLabel,
                                style: AppTypography.fieldLabel),
                            Text('$degrees°',
                                style: AppTypography.heroValue
                                    .copyWith(fontSize: 48)),
                            Text(direction, style: AppTypography.body),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(l10n.compassNorthNote, style: AppTypography.bodySecondary),
        const SizedBox(height: 12),
        Text(l10n.compassHint, style: AppTypography.bodySecondary),
      ],
    );
  }
}

/// The rotating card: ticks every 5°, numbers every 30° and four letters.
class _DialPainter extends CustomPainter {
  /// North, east, south, west.
  final List<String> cardinals;

  const _DialPainter(this.cardinals);

  @override
  void paint(Canvas canvas, Size size) {
    final centre = size.center(Offset.zero);
    // Leaves room above the dial for the fixed pointer.
    final radius = size.shortestSide / 2 - 22;

    canvas.drawCircle(centre, radius, Paint()..color = AppColors.surface);
    canvas.drawCircle(
      centre,
      radius,
      Paint()
        ..color = AppColors.borderActive
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    canvas.translate(centre.dx, centre.dy);
    for (var degrees = 0; degrees < 360; degrees += 5) {
      final isMajor = degrees % 30 == 0;
      canvas.drawLine(
        Offset(0, -radius + 4),
        Offset(0, -radius + (isMajor ? 16 : 10)),
        Paint()
          ..color = degrees == 0
              ? AppColors.errorRed
              : isMajor
                  ? AppColors.textSecondary
                  : AppColors.borderActive
          ..strokeWidth = isMajor ? 2 : 1,
      );
      if (degrees % 90 == 0) {
        _label(
          canvas,
          cardinals[degrees ~/ 90],
          radius - 34,
          AppTypography.primaryValue.copyWith(
            fontWeight: FontWeight.w700,
            color: degrees == 0 ? AppColors.errorRed : AppColors.textPrimary,
          ),
        );
      } else if (isMajor) {
        _label(canvas, '$degrees', radius - 28, AppTypography.monoSmall);
      }
      canvas.rotate(5 * math.pi / 180);
    }
  }

  void _label(Canvas canvas, String text, double distance, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      Offset(-painter.width / 2, -distance - painter.height / 2),
    );
    painter.dispose();
  }

  @override
  bool shouldRepaint(_DialPainter oldDelegate) =>
      cardinals.join() != oldDelegate.cardinals.join();
}

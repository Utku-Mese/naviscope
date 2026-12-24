import 'package:flutter/widgets.dart';

/// Rotates [child] to [degrees] along the shorter way round, so a heading
/// going from 359° to 1° moves by 2° instead of spinning back a full turn.
class SmoothRotation extends StatefulWidget {
  final double degrees;
  final Widget child;

  const SmoothRotation({super.key, required this.degrees, required this.child});

  @override
  State<SmoothRotation> createState() => _SmoothRotationState();
}

class _SmoothRotationState extends State<SmoothRotation> {
  /// Not limited to 0–360, so that [AnimatedRotation] never jumps.
  late double _total = widget.degrees;

  @override
  void didUpdateWidget(SmoothRotation oldWidget) {
    super.didUpdateWidget(oldWidget);
    _total += shortestTurn(_total, widget.degrees);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedRotation(
      turns: _total / 360,
      duration: const Duration(milliseconds: 90),
      child: widget.child,
    );
  }
}

/// Signed turn from one heading to another, between -180 and 180 degrees.
double shortestTurn(double from, double to) => (to - from + 540) % 360 - 180;

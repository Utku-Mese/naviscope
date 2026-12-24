import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Widest a column of cards gets on tablets and in landscape.
const double _maxContentWidth = 720;

/// Padding for scrollable page content. Keeps content clear of the gesture
/// bar and of display cutouts, and centres it on wide screens.
EdgeInsets pagePadding(BuildContext context, {double top = 8}) {
  final insets = MediaQuery.paddingOf(context);
  final available =
      MediaQuery.sizeOf(context).width - insets.left - insets.right;
  final side = math.max(16.0, (available - _maxContentWidth) / 2);
  return EdgeInsets.fromLTRB(
    insets.left + side,
    top,
    insets.right + side,
    insets.bottom + 32,
  );
}

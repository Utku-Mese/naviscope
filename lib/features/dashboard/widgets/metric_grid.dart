import 'package:flutter/material.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../../domain/models/location_sample.dart';
import '../../../l10n/extensions/direction_l10n.dart';
import '../../../shared/widgets/stat_card.dart';
import '../../settings/app_settings.dart';
import '../../settings/unit_formatter.dart';

class MetricGrid extends StatelessWidget {
  final LocationSample location;
  final UnitFormatter formatter;
  final bool isLive;

  const MetricGrid({
    super.key,
    required this.location,
    required this.formatter,
    this.isLive = true,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final heading = location.heading;
    final speed = formatter.speed(location.speed);
    final horizontal = formatter.accuracy(location.horizontalAccuracy);
    final vertical = formatter.accuracy(location.verticalAccuracy);

    // The second speed unit is the one the main value does not already show.
    final otherSpeed = UnitFormatter(
      system: formatter.system == UnitSystem.nautical
          ? UnitSystem.metric
          : UnitSystem.nautical,
      languageCode: formatter.languageCode,
    ).speed(location.speed);

    return Column(
      children: [
        _row(
          _card(l10n.dashSpeed, speed.value, speed.unit, '$otherSpeed'),
          _card(
            l10n.dashHeading,
            heading == null
                ? Measurement.missingValue
                : formatter.number(heading % 360),
            heading == null ? null : l10n.unitDegrees,
            heading == null ? l10n.headingUnknown : l10n.directionName(heading),
          ),
        ),
        const SizedBox(height: 10),
        _row(
          _card(l10n.dashAccuracy, horizontal.value, horizontal.unit,
              l10n.dashRadius68),
          _card(l10n.dashVerticalAccuracy, vertical.value, vertical.unit,
              l10n.dashRange68),
        ),
      ],
    );
  }

  Widget _row(Widget left, Widget right) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(child: left),
          const SizedBox(width: 10),
          Expanded(child: right),
        ],
      ),
    );
  }

  Widget _card(String label, String value, String? unit, String subLabel) {
    final isMissing = value == Measurement.missingValue;
    return StatCard(
      label: label,
      value: value,
      unit: isMissing ? null : unit,
      size: StatCardSize.secondary,
      isLive: isLive && !isMissing,
      subLabel: subLabel,
    );
  }
}

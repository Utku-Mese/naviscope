import 'package:intl/intl.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../../domain/models/recorded_session.dart';

/// `4:07` or `1:04:07`.
String formatElapsed(Duration d) {
  String two(int n) => n.toString().padLeft(2, '0');
  final minutes = d.inMinutes % 60;
  final seconds = two(d.inSeconds % 60);
  return d.inHours > 0
      ? '${d.inHours}:${two(minutes)}:$seconds'
      : '$minutes:$seconds';
}

({String value, String unit}) formatDistance(
        double meters, AppLocalizations l10n) =>
    meters < 1000
        ? (value: meters.toStringAsFixed(0), unit: l10n.unitMeters)
        : (
            value: (meters / 1000).toStringAsFixed(2),
            unit: l10n.sessionUnitKm
          );

String formatSessionDate(DateTime startedAt, AppLocalizations l10n) =>
    DateFormat.yMMMd(l10n.localeName).add_Hm().format(startedAt.toLocal());

String sessionTitle(SessionSummary session, AppLocalizations l10n) =>
    session.name ?? formatSessionDate(session.startedAt, l10n);

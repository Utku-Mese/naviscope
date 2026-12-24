import 'package:naviscope/l10n/app_localizations.dart';

/// A short, rounded-down age such as "12 s" or "3 h".
String ageText(AppLocalizations l10n, Duration age) {
  if (age.inMinutes < 1) return l10n.ageSeconds(age.inSeconds);
  if (age.inHours < 1) return l10n.ageMinutes(age.inMinutes);
  if (age.inDays < 1) return l10n.ageHours(age.inHours);
  return l10n.ageDays(age.inDays);
}

import 'package:naviscope/l10n/app_localizations.dart';

/// Index of the nearest of the eight compass points, north being 0.
int compassPoint(double degrees) => ((degrees % 360 + 22.5) ~/ 45) % 8;

extension DirectionL10n on AppLocalizations {
  /// "NW" for 315°.
  String directionShort(double degrees) => [
        headingN,
        headingNE,
        headingE,
        headingSE,
        headingS,
        headingSW,
        headingW,
        headingNW,
      ][compassPoint(degrees)];

  /// "Northwest" for 315°.
  String directionName(double degrees) => [
        directionN,
        directionNE,
        directionE,
        directionSE,
        directionS,
        directionSW,
        directionW,
        directionNW,
      ][compassPoint(degrees)];
}

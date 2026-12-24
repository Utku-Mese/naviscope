import '../tools/geo/coordinate_format.dart';

enum UnitSystem { metric, imperial, nautical }

/// User preferences that change how the app looks or behaves.
/// The language is stored separately, see `locale_notifier.dart`.
class AppSettings {
  final UnitSystem unitSystem;
  final CoordinateFormat coordinateFormat;
  final bool keepScreenOn;

  const AppSettings({
    this.unitSystem = UnitSystem.metric,
    this.coordinateFormat = CoordinateFormat.dms,
    this.keepScreenOn = false,
  });

  AppSettings copyWith({
    UnitSystem? unitSystem,
    CoordinateFormat? coordinateFormat,
    bool? keepScreenOn,
  }) {
    return AppSettings(
      unitSystem: unitSystem ?? this.unitSystem,
      coordinateFormat: coordinateFormat ?? this.coordinateFormat,
      keepScreenOn: keepScreenOn ?? this.keepScreenOn,
    );
  }
}

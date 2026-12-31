import 'package:material_ui/material_ui.dart';
import 'package:wildlog/l10n/l10n.dart';

/// Whether distances are in miles and feet or in kilometers and meters.
enum DistanceUnits {
  /// Miles and feet.
  imperial,

  /// Kilometers and meters.
  metric;

  /// The regions that measure trails in miles and feet.
  static const Set<String> imperialRegions = {'US', 'LR', 'MM'};

  /// The units of [locale]'s region, or of [parksCountry] (an ISO 3166-1
  /// code) when the locale names no region.
  static DistanceUnits of(Locale locale, String parksCountry) =>
      imperialRegions.contains(locale.countryCode ?? parksCountry)
      ? imperial
      : metric;

  static const double _metersPerMile = 1609.344;
  static const double _metersPerFoot = 0.3048;

  /// [meters] as a trail distance in these units.
  double distance(double meters) => switch (this) {
    imperial => meters / _metersPerMile,
    metric => meters / 1000,
  };

  /// [meters] as a climb in these units, rounded.
  int climb(double meters) => switch (this) {
    imperial => (meters / _metersPerFoot).round(),
    metric => meters.round(),
  };

  /// What a distance in these units is.
  String distanceLabel(AppLocalizations l10n) => switch (this) {
    imperial => l10n.statsMilesLabel,
    metric => l10n.statsKilometersLabel,
  };

  /// What a climb in these units is.
  String climbLabel(AppLocalizations l10n) => switch (this) {
    imperial => l10n.statsFeetLabel,
    metric => l10n.statsMetersLabel,
  };
}

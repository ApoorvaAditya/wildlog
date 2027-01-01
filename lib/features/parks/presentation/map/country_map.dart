import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart' show Rect;
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/presentation/map/ca_province_outlines.g.dart';
import 'package:wildlog/features/parks/presentation/map/canada_projection.dart';
import 'package:wildlog/features/parks/presentation/map/map_area.dart';
import 'package:wildlog/features/parks/presentation/map/us_projections.dart';
import 'package:wildlog/features/parks/presentation/map/us_state_outlines.g.dart';

/// The flat map of one country: the main map and, for what lies too far
/// away from it, insets.
///
/// Flat maps are code, because each country needs its own projection; the
/// parks are data. A country without one is still shown in lists.
abstract interface class CountryMap {
  /// The flat map of [country], or `None` when there is none yet.
  static Option<CountryMap> of(Country country) => switch (country.code) {
    'US' => const Some(UsMap()),
    'CA' => const Some(CanadaMap()),
    _ => const None(),
  };

  /// The map that shows most of the country.
  MapArea get main;

  /// The places [main] leaves out, in the order they are shown.
  List<MapInset> get insets;
}

/// The US: the 48 states between Canada and Mexico, with insets for Alaska,
/// Hawaii and the two territories that have a national park.
final class UsMap implements CountryMap {
  /// Creates the map.
  const new();

  static final MapArea _lower48 = MapArea(
    // us-atlas draws in 975 x 610. A little more at the foot keeps the pin
    // of Dry Tortugas, the southernmost park, whole.
    window: const Rect.fromLTWH(0, 0, 975, 624),
    outlines: usStateOutlines,
    projection: UsProjections.lower48,
  );

  static final List<MapInset> _insets = [
    MapInset(
      name: (l10n) => l10n.parkMapRegionAlaska,
      area: MapArea(
        // Without the far Aleutians, which have no park and would make the
        // rest of Alaska a third smaller.
        window: const Rect.fromLTWH(28, 463, 180, 144),
        outlines: usAlaskaOutlines,
        projection: UsProjections.alaska,
      ),
    ),
    MapInset(
      name: (l10n) => l10n.parkMapRegionHawaii,
      area: MapArea(
        window: const Rect.fromLTWH(210, 515, 128, 102.4),
        outlines: usHawaiiOutlines,
        projection: UsProjections.hawaii,
      ),
    ),
    MapInset(
      name: (l10n) => l10n.parkMapRegionAmericanSamoa,
      area: MapArea(
        window: _island,
        outlines: usAmericanSamoaOutlines,
        projection: UsProjections.americanSamoa,
      ),
    ),
    MapInset(
      name: (l10n) => l10n.parkMapRegionVirginIslands,
      area: MapArea(
        window: _island,
        outlines: usVirginIslandsOutlines,
        projection: UsProjections.virginIslands,
      ),
    ),
  ];

  static const Rect _island = Rect.fromLTWH(0, 0, 200, 160);

  @override
  MapArea get main => _lower48;

  @override
  List<MapInset> get insets => _insets;
}

/// Canada, whole: its parks lie no closer together than those of the US, so
/// zooming is enough to tell them apart.
final class CanadaMap implements CountryMap {
  /// Creates the map.
  const new();

  static final MapArea _canada = MapArea(
    window: const Rect.fromLTWH(0, 0, 979, 836),
    outlines: caProvinceOutlines,
    projection: canadaProjection,
  );

  @override
  MapArea get main => _canada;

  @override
  List<MapInset> get insets => const [];
}

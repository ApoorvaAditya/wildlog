import 'dart:ui' show Offset, Size;

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/map_area.dart';
import 'package:wildlog/features/parks/presentation/map/map_camera.dart';

/// A park and where its pin goes, as fractions of the map's width and
/// height.
typedef PlacedPark = ({Park park, ParkStatus status, Offset position});

/// A park no map shows, and its status.
typedef OffMapPark = ({Park park, ParkStatus status});

/// An inset and what it shows.
typedef InsetLayout = ({MapInset inset, MapAreaLayout layout});

/// What a [CountryMap] shows for an overview: the main map, the insets that
/// have parks, and the parks that are on none of them.
final class ParkMapLayout {
  /// Lays out [overview] on [map].
  factory of(ParkOverview overview, CountryMap map) {
    final shades = <String, ParkStatus>{};
    final placed = <MapArea, List<PlacedPark>>{};
    final offMap = <OffMapPark>[];
    final areas = [map.main, for (final inset in map.insets) inset.area];
    for (final park in overview.catalog.parks.items) {
      final status = overview.statusOf(park);
      for (final region in park.regions.items) {
        final shade = shades[region.value];
        if (shade == null || _rank(status) < _rank(shade)) {
          shades[region.value] = status;
        }
      }
      // The first map that has the place shows it.
      final place = areas
          .map((area) => area.project(park.location).map((p) => (area, p)))
          .firstWhere((place) => place.isSome(), orElse: () => const None());
      switch (place) {
        case Some(value: (final area, final position)):
          (placed[area] ??= []).add((
            park: park,
            status: status,
            position: position,
          ));
        case None():
          offMap.add((park: park, status: status));
      }
    }

    MapAreaLayout layoutOf(MapArea area) => MapAreaLayout._(
      area: area,
      shades: shades,
      // Completed parks are drawn last, on top of the rest.
      placed: [...?placed[area]]
        ..sort((a, b) => _rank(b.status) - _rank(a.status)),
    );
    return ParkMapLayout._(
      main: layoutOf(map.main),
      insets: [
        for (final inset in map.insets)
          if (placed.containsKey(inset.area))
            (inset: inset, layout: layoutOf(inset.area)),
      ],
      offMap: offMap,
      map: map,
    );
  }

  const new _({
    required this.map,
    required this.main,
    required this.insets,
    required this.offMap,
  });

  /// The map the parks are laid out on.
  final CountryMap map;

  /// The country's main map.
  final MapAreaLayout main;

  /// The insets with at least one park.
  final List<InsetLayout> insets;

  /// The parks that have no place on any map.
  final List<OffMapPark> offMap;

  /// Lower is further along: completed first, not visited last.
  static int _rank(ParkStatus status) => switch (status) {
    ParkStatus.completed => 0,
    ParkStatus.mostlyComplete => 1,
    ParkStatus.needToGoBack => 2,
    ParkStatus.notVisited => 3,
  };
}

/// What one [MapArea] shows: its regions' shades and its pins.
final class MapAreaLayout {
  const new _({required this.area, required this.shades, required this.placed});

  /// The map.
  final MapArea area;

  /// The furthest status reached in each region that has parks, by ISO
  /// 3166-2 code. A region without parks has no shade.
  final Map<String, ParkStatus> shades;

  /// The parks with a pin, in the order they are drawn.
  final List<PlacedPark> placed;

  /// How many of the parks here the user has been to.
  int get visitedCount => placed.where((p) => p.status.isVisited).length;

  /// The park whose pin is nearest to [point] and no further than [radius],
  /// or `None`. Both are in pixels of a view of [size] that shows [camera].
  Option<Park> parkAt(
    Offset point, {
    required double radius,
    required Size size,
    MapCamera camera = MapCamera.whole,
  }) {
    PlacedPark? best;
    var bestDistance = radius;
    for (final placedPark in placed) {
      final pin = camera.toView(placedPark.position);
      final distance = (pin.scale(size.width, size.height) - point).distance;
      if (distance <= bestDistance) {
        best = placedPark;
        bestDistance = distance;
      }
    }
    return Option.fromNullable(best?.park);
  }
}

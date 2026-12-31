import 'dart:ui' show Offset;

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';

/// A park and where its pin goes in the map's viewport.
typedef PlacedPark = ({Park park, ParkStatus status, Offset position});

/// A park the map cannot show, and its status.
typedef OffMapPark = ({Park park, ParkStatus status});

/// What a [CountryMap] shows for an overview: each region's shade, the
/// pins, and the parks the map cannot show (such as territories outside it).
final class ParkMapLayout {
  /// Lays out [overview] on [map].
  factory of(ParkOverview overview, CountryMap map) {
    final placed = <PlacedPark>[];
    final offMap = <OffMapPark>[];
    final shades = <String, ParkStatus>{};
    for (final park in overview.catalog.parks.items) {
      final status = overview.statusOf(park);
      for (final region in park.regions.items) {
        final shade = shades[region.value];
        if (shade == null || _rank(status) < _rank(shade)) {
          shades[region.value] = status;
        }
      }
      switch (map.project(park.location)) {
        case Some(value: final position):
          placed.add((park: park, status: status, position: position));
        case None():
          offMap.add((park: park, status: status));
      }
    }
    return ParkMapLayout._(
      map: map,
      shades: shades,
      placed: placed,
      offMap: offMap,
    );
  }

  new _({
    required this.map,
    required this.shades,
    required this.placed,
    required this.offMap,
  });

  /// The map the parks are laid out on.
  final CountryMap map;

  /// The furthest status reached in each region that has parks, by ISO
  /// 3166-2 code. A region without parks has no shade.
  final Map<String, ParkStatus> shades;

  /// The parks with a pin, in catalog order.
  final List<PlacedPark> placed;

  /// The parks that have no place on the map.
  final List<OffMapPark> offMap;

  /// The park whose pin is nearest to [point] (in map coordinates) and no
  /// further than [radius], or `None`.
  Option<Park> parkAt(Offset point, {required double radius}) {
    PlacedPark? best;
    var bestDistance = radius;
    for (final placedPark in placed) {
      final distance = (placedPark.position - point).distance;
      if (distance <= bestDistance) {
        best = placedPark;
        bestDistance = distance;
      }
    }
    return Option.fromNullable(best?.park);
  }

  /// Lower is further along: completed first, not visited last.
  static int _rank(ParkStatus status) => switch (status) {
    ParkStatus.completed => 0,
    ParkStatus.mostlyComplete => 1,
    ParkStatus.needToGoBack => 2,
    ParkStatus.notVisited => 3,
  };
}

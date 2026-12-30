import 'dart:ui' show Offset;

import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';
import 'package:wildlog/features/parks/presentation/map/albers_usa_projection.dart';

/// A park and where its pin goes in the 975 x 610 map.
typedef PlacedPark = ({Park park, ParkStatus status, Offset position});

/// A park the map cannot show, and its status.
typedef OffMapPark = ({Park park, ParkStatus status});

/// What the map shows for an overview: each state's shade, the pins, and
/// the parks the map cannot show (those in territories outside it).
final class ParkMapLayout {
  /// Lays out [overview].
  factory of(ParkOverview overview) {
    final placed = <PlacedPark>[];
    final offMap = <OffMapPark>[];
    final shades = <UsRegion, ParkStatus>{};
    for (final park in overview.catalog.parks.items) {
      final status = overview.statusOf(park);
      for (final region in park.regions.items) {
        final shade = shades[region];
        if (shade == null || _rank(status) < _rank(shade)) {
          shades[region] = status;
        }
      }
      switch (AlbersUsaProjection.project(park.location)) {
        case Some(value: final position):
          placed.add((park: park, status: status, position: position));
        case None():
          offMap.add((park: park, status: status));
      }
    }
    return ParkMapLayout._(shades: shades, placed: placed, offMap: offMap);
  }

  new _({required this.shades, required this.placed, required this.offMap});

  /// The furthest status reached in each region that has parks. A region
  /// without parks has no shade.
  final Map<UsRegion, ParkStatus> shades;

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

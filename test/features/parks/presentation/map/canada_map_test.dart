import 'dart:io';
import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/map/conic_projection.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';

import '../../helpers.dart';
import 'map_geometry.dart';

void main() {
  const map = CanadaMap();
  final catalog =
      decodeJsonModel(
            File('assets/parks/ca.json').readAsStringSync(),
            ParkCatalogModel.fromJson,
          )
          .flatMap((m) => m.toDomain(countryOf('CA', 'Canada')))
          .getOrElse(() => fail('invalid ca.json'));
  final layout = ParkMapLayout.of(
    ParkOverview(catalog: catalog, progress: progressOf({})),
    map,
  );

  test('the outlines cover the 13 provinces and territories', () {
    expect(map.main.outlines, hasLength(13));
  });

  test('the whole country fits the map', () {
    for (final ring in map.main.outlines.values.expand((r) => r)) {
      for (var i = 0; i < ring.length; i += 2) {
        expect(
          map.main.window.deflate(4).contains(Offset(ring[i], ring[i + 1])),
          isTrue,
        );
      }
    }
  });

  test('every park is on the one map', () {
    expect(layout.offMap, isEmpty);
    expect(layout.insets, isEmpty);
    expect(layout.main.placed, hasLength(catalog.parks.length));
  });

  test('every pin lands in or next to its province', () {
    expect(misplacedIn(layout.main, slack: 3), isEmpty);
  });

  // The closest two of the US, Sequoia and Kings Canyon, are 0.9% of the
  // map's width apart; no pair here is harder to tell apart.
  test('no two pins are closer than those of the US map', () {
    final pins = layout.main.placed;
    final ratio = 1 / map.main.size.aspectRatio;
    for (final (i, a) in pins.indexed) {
      for (final b in pins.skip(i + 1)) {
        expect(
          (a.position - b.position).scale(1, ratio).distance,
          greaterThan(0.0085),
          reason: '${a.park.id.value} and ${b.park.id.value}',
        );
      }
    }
  });

  test('the conformal projection is true to scale on its parallels', () {
    final projection = ConicProjection.conformal(
      rotate: 95,
      centerLatitude: 62,
      parallels: (49, 77),
      scale: 1000,
      translate: (0, 0),
    );
    final (x, y) = projection.place(latitude: 62, longitude: -95);
    expect(x, closeTo(0, 1e-9));
    expect(y, closeTo(0, 1e-9));
    for (final latitude in [49.0, 77.0]) {
      final (x0, y0) = projection.place(latitude: latitude, longitude: -95);
      final (x1, y1) = projection.place(latitude: latitude, longitude: -94.99);
      const step = 0.01 * math.pi / 180;
      expect(
        (Offset(x1, y1) - Offset(x0, y0)).distance,
        closeTo(1000 * step * math.cos(latitude * math.pi / 180), 1e-6),
      );
    }
  });
}

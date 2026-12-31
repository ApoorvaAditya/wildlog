import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/value_objects/geo_point.dart';
import 'package:wildlog/features/parks/domain/value_objects/region_code.dart';
import 'package:wildlog/features/parks/presentation/map/albers_usa_projection.dart';
import 'package:wildlog/features/parks/presentation/map/us_state_outlines.g.dart';

import '../../helpers.dart';

/// How far [point] is from the nearest edge of [region]'s outline.
double _distanceToEdge(RegionCode region, Offset point) {
  var best = double.infinity;
  for (final ring in usStateOutlines[region.value] ?? const <List<double>>[]) {
    for (var i = 0; i + 3 < ring.length; i += 2) {
      final a = Offset(ring[i], ring[i + 1]);
      final b = Offset(ring[i + 2], ring[i + 3]);
      final ab = b - a;
      final length2 = ab.distanceSquared;
      final t = length2 == 0
          ? 0.0
          : (((point - a).dx * ab.dx + (point - a).dy * ab.dy) / length2).clamp(
              0.0,
              1.0,
            );
      final distance = (point - (a + ab * t)).distance;
      if (distance < best) best = distance;
    }
  }
  return best;
}

/// Even-odd point in polygon over every ring of [region]'s outline.
bool _inside(RegionCode region, Offset point) {
  var inside = false;
  for (final ring in usStateOutlines[region.value] ?? const <List<double>>[]) {
    for (var i = 0, j = ring.length - 2; i < ring.length; j = i, i += 2) {
      final (xi, yi, xj, yj) = (ring[i], ring[i + 1], ring[j], ring[j + 1]);
      if ((yi > point.dy) != (yj > point.dy) &&
          point.dx < (xj - xi) * (point.dy - yi) / (yj - yi) + xi) {
        inside = !inside;
      }
    }
  }
  return inside;
}

GeoPoint _point(double latitude, double longitude) => GeoPoint.create(
  latitude: latitude,
  longitude: longitude,
).getOrElse((f) => fail('$f'));

void main() {
  final parks =
      decodeJsonModel(
            File('assets/parks/us.json').readAsStringSync(),
            ParkCatalogModel.fromJson,
          )
          .flatMap((m) => m.toDomain(unitedStates))
          .getOrElse(() => fail('invalid us.json'));

  test('the outlines cover the 50 states and DC', () {
    expect(usStateOutlines, hasLength(51));
    expect(usStateOutlines.keys, isNot(contains('US-PR')));
    expect(usStateOutlines.keys, everyElement(startsWith('US-')));
  });

  // Parks that are mostly water (Isle Royale, Biscayne) may sit just off the
  // simplified coast, so a pin within a few pixels of its state counts.
  test('every park on the map lands in or next to one of its states', () {
    final misplaced = <String>[];
    for (final park in parks.parks.items) {
      switch (AlbersUsaProjection.project(park.location)) {
        case Some(value: final position):
          if (!park.regions.items.any(
            (r) => _inside(r, position) || _distanceToEdge(r, position) < 6,
          )) {
            misplaced.add('${park.id.value} at $position');
          }
        case None():
          expect(
            park.regions.items.every(
              (r) => !usStateOutlines.containsKey(r.value),
            ),
            isTrue,
            reason: '${park.id.value} is in a state but has no position',
          );
      }
    }
    expect(misplaced, isEmpty);
  });

  test('Alaska and Hawaii go to their insets at the bottom left', () {
    final denali = AlbersUsaProjection.project(_point(63.33, -150.5))
        .getOrElse(() => fail('no position'));
    final kilauea = AlbersUsaProjection.project(_point(19.4, -155.3))
        .getOrElse(() => fail('no position'));
    expect(denali.dx, lessThan(250));
    expect(denali.dy, greaterThan(430));
    expect(kilauea.dx, inInclusiveRange(200, 350));
    expect(kilauea.dy, greaterThan(500));
  });

  test('places outside the three areas have no position', () {
    for (final (lat, lng) in [
      (-14.25, -170.68),
      (18.33, -64.73),
      (51.5, 0.0),
    ]) {
      expect(AlbersUsaProjection.project(_point(lat, lng)), const None());
    }
  });

  test('longitudes past the antimeridian wrap around', () {
    // Attu, in the western Aleutians, is east of 180 degrees: like d3, it
    // lands in the Alaska inset, just past the left edge.
    final attu = AlbersUsaProjection.project(_point(52.9, 173.1))
        .getOrElse(() => fail('no position'));
    expect(attu.dx, closeTo(-55.05, 0.01));
    expect(attu.dy, closeTo(572.55, 0.01));
  });
}

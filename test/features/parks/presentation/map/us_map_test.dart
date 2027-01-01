import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/map_area.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/map/us_projections.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map_painter.dart';
import 'package:wildlog/l10n/gen/app_localizations_en.dart';

import '../../helpers.dart';

/// How far [point] is from the nearest edge of [region]'s outline.
double _distanceToEdge(MapArea area, String region, Offset point) {
  var best = double.infinity;
  for (final ring in area.outlines[region] ?? const <List<double>>[]) {
    for (var i = 0; i + 3 < ring.length; i += 2) {
      final a = Offset(ring[i], ring[i + 1]);
      final ab = Offset(ring[i + 2], ring[i + 3]) - a;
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
bool _inside(MapArea area, String region, Offset point) {
  var inside = false;
  for (final ring in area.outlines[region] ?? const <List<double>>[]) {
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

void main() {
  const map = UsMap();
  final areas = [map.main, for (final inset in map.insets) inset.area];
  final catalog =
      decodeJsonModel(
            File('assets/parks/us.json').readAsStringSync(),
            ParkCatalogModel.fromJson,
          )
          .flatMap((m) => m.toDomain(unitedStates))
          .getOrElse(() => fail('invalid us.json'));
  final layout = ParkMapLayout.of(
    ParkOverview(catalog: catalog, progress: progressOf({})),
    map,
  );

  test('the outlines cover the 50 states, DC and two territories', () {
    expect(map.main.outlines, hasLength(49));
    expect(
      [for (final inset in map.insets) ...inset.area.outlines.keys],
      ['US-AK', 'US-HI', 'US-AS', 'US-VI'],
    );
  });

  test('every park is on a map, in the inset of its region', () {
    expect(layout.offMap, isEmpty);
    final l10n = AppLocalizationsEn();
    expect(
      {
        for (final (:inset, :layout) in layout.insets)
          inset.name(l10n): layout.placed.length,
      },
      {'Alaska': 8, 'Hawaii': 2, 'American Samoa': 1, 'Virgin Islands': 1},
    );
    expect(layout.main.placed, hasLength(53));
  });

  // Parks that are mostly water (Isle Royale, Biscayne) may sit just off the
  // simplified coast, so a pin within a few pixels of its state counts.
  test('every pin lands in or next to one of its states', () {
    final misplaced = <String>[];
    for (final shown in [
      layout.main,
      for (final inset in layout.insets) inset.layout,
    ]) {
      final area = shown.area;
      for (final (:park, status: _, :position) in shown.placed) {
        final point =
            area.window.topLeft +
            position.scale(area.window.width, area.window.height);
        if (!park.regions.items.any(
          (r) =>
              _inside(area, r.value, point) ||
              _distanceToEdge(area, r.value, point) < 6,
        )) {
          misplaced.add('${park.id.value} at $point');
        }
      }
    }
    expect(misplaced, isEmpty);
  });

  test('the islands fit their maps', () {
    for (final inset in map.insets.skip(2)) {
      for (final ring in inset.area.outlines.values.expand((r) => r)) {
        for (var i = 0; i < ring.length; i += 2) {
          expect(
            inset.area.window.deflate(8).contains(Offset(ring[i], ring[i + 1])),
            isTrue,
          );
        }
      }
    }
  });

  test('a place outside every area is on no map', () {
    for (final (latitude, longitude) in [(51.5, 0.0), (13.45, 144.78)]) {
      final point = parkOf(latitude: latitude, longitude: longitude).location;
      for (final area in areas) {
        expect(area.project(point), const None());
      }
    }
  });

  test('longitudes past the antimeridian wrap around', () {
    // Attu, in the western Aleutians, is east of 180 degrees: like d3, it is
    // drawn just past the left edge of the 975 x 610 map.
    final (x, y) = UsProjections.alaska.place(latitude: 52.9, longitude: 173.1);
    expect(x, closeTo(-55.05, 0.01));
    expect(y, closeTo(572.55, 0.01));
  });

  test('no pin lies under the zoom buttons, also on a small phone', () {
    for (final width in [320.0, 390.0]) {
      final size = Size(width, width / map.main.size.aspectRatio);
      // Two buttons of 48 and the gap beside them.
      final buttons = map.freeCorner.inscribe(
        const Size(104, 48),
        Offset.zero & size,
      );
      for (final pin in layout.main.placed) {
        expect(
          buttons
              .inflate(ParkMapPainter.pinRadius)
              .contains(pin.position.scale(size.width, size.height)),
          isFalse,
          reason: '${pin.park.id.value} at $width',
        );
      }
    }
  });
}

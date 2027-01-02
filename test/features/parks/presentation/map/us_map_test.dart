import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/map/us_projections.dart';
import 'package:wildlog/l10n/gen/app_localizations_en.dart';

import '../../helpers.dart';
import 'map_geometry.dart';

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

  test('every pin lands in or next to one of its states', () {
    for (final shown in [
      layout.main,
      for (final inset in layout.insets) inset.layout,
    ]) {
      expect(misplacedIn(shown, slack: 6), isEmpty);
    }
  });

  // Strictly: on maps this close, a pin in the sea would show.
  test('the pins of the islands stand on land', () {
    for (final (:inset, :layout) in layout.insets.skip(2)) {
      final pin = layout.placed.single;
      final window = inset.area.window;
      final point =
          window.topLeft + pin.position.scale(window.width, window.height);
      expect(
        isInside(inset.area, pin.park.regions.items.first.value, point),
        isTrue,
        reason: pin.park.id.value,
      );
    }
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
}

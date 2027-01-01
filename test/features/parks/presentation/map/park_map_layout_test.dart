import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/map_camera.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';

import '../../helpers.dart';

void main() {
  const size = Size(390, 250);

  test('places parks on the main map, in insets, or on neither', () {
    final layout = ParkMapLayout.of(
      overviewOf().copyWith(catalog: catalogOf([...sampleParks, guamPark])),
      const UsMap(),
    );
    expect(layout.main.placed.map((p) => p.park.id.value), [
      'yosemite',
      'zion',
    ]);
    // Insets without a park are left out.
    expect(
      layout.insets.single.layout.placed.single.park.id.value,
      'american-samoa',
    );
    expect(layout.offMap.single.park, guamPark);
    expect(layout.offMap.single.status, ParkStatus.notVisited);
  });

  test('counts the parks visited, and draws completed ones on top', () {
    final main = ParkMapLayout.of(
      overviewOf({'yosemite': ParkStatus.completed}),
      const UsMap(),
    ).main;
    expect(main.visitedCount, 1);
    expect(main.placed.map((p) => p.park.id.value), ['zion', 'yosemite']);
  });

  test('shades a region by the furthest status of its parks', () {
    final layout = ParkMapLayout.of(
      overviewOf({'zion': ParkStatus.needToGoBack}),
      const UsMap(),
    );
    expect(layout.main.shades, {
      'US-UT': ParkStatus.needToGoBack,
      'US-CA': ParkStatus.notVisited,
      'US-AS': ParkStatus.notVisited,
    });

    final twoParks = ParkMapLayout.of(
      overviewOf().copyWith(
        catalog: catalogOf([
          parkOf(),
          parkOf(id: 'arches', name: 'Arches', npsCode: 'arch'),
          parkOf(id: 'bryce', name: 'Bryce', npsCode: 'brca'),
        ]),
        progress: progressOf({
          'arches': ParkStatus.mostlyComplete,
          'zion': ParkStatus.completed,
          'bryce': ParkStatus.notVisited,
        }),
      ),
      const UsMap(),
    );
    expect(twoParks.main.shades['US-UT'], ParkStatus.completed);
  });

  test('parkAt finds the nearest pin within the radius', () {
    final main = ParkMapLayout.of(overviewOf(), const UsMap()).main;
    final zion = main.placed.firstWhere((p) => p.park.id.value == 'zion');
    final pin = zion.position.scale(size.width, size.height);
    expect(
      main.parkAt(pin + const Offset(3, 0), radius: 10, size: size),
      Some(zion.park),
    );
    expect(
      main.parkAt(pin + const Offset(30, 0), radius: 10, size: size),
      const None(),
    );
  });

  test('the radius is on screen, so zooming in tells parks apart', () {
    final main = ParkMapLayout.of(overviewOf(), const UsMap()).main;
    final zion = main.placed.firstWhere((p) => p.park.id.value == 'zion');
    final camera = MapCamera.whole.zoomedIn(at: zion.position);
    final pin = zion.position.scale(size.width, size.height);
    for (final (distance, found) in [(9.0, true), (11.0, false)]) {
      expect(
        main
            .parkAt(
              pin + Offset(distance, 0),
              radius: 10,
              size: size,
              camera: camera,
            )
            .isSome(),
        found,
      );
    }
  });

  test('the US and Canada have a flat map, other countries none yet', () {
    expect(CountryMap.of(unitedStates), const Some(UsMap()));
    expect(CountryMap.of(countryOf('CA', 'Canada')), const Some(CanadaMap()));
    expect(CountryMap.of(countryOf('NZ', 'New Zealand')), const None());
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/domain/value_objects/us_region.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';

import '../../helpers.dart';

void main() {
  test('places parks on the map and lists the others', () {
    final layout = ParkMapLayout.of(overviewOf());
    expect(layout.placed.map((p) => p.park.id.value), ['yosemite', 'zion']);
    expect(layout.offMap.map((p) => p.park.id.value), ['american-samoa']);
    expect(layout.offMap.single.status, ParkStatus.notVisited);
  });

  test('shades a region by the furthest status of its parks', () {
    final layout = ParkMapLayout.of(
      overviewOf({'zion': ParkStatus.needToGoBack}),
    );
    expect(layout.shades, {
      UsRegion.utah: ParkStatus.needToGoBack,
      UsRegion.california: ParkStatus.notVisited,
      UsRegion.americanSamoa: ParkStatus.notVisited,
    });

    final twoParks = ParkMapLayout.of(
      overviewOf({'zion': ParkStatus.completed}).copyWith(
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
    );
    expect(twoParks.shades[UsRegion.utah], ParkStatus.completed);
  });

  test('parkAt finds the nearest pin within the radius', () {
    final layout = ParkMapLayout.of(overviewOf());
    final zion = layout.placed.firstWhere((p) => p.park.id.value == 'zion');
    expect(
      layout.parkAt(zion.position + const Offset(3, 0), radius: 10),
      Some(zion.park),
    );
    expect(
      layout.parkAt(zion.position + const Offset(30, 0), radius: 10),
      const None(),
    );
  });
}

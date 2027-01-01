import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/datasources/asset_park_catalog_data_source.dart';
import 'package:wildlog/features/parks/data/models/country_index_model.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_designation.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';

/// Checks the park data that ships with the app: the index and every
/// country's file.
void main() {
  final index = decodeJsonModel(
    File(AssetParkCatalogDataSource.indexKey).readAsStringSync(),
    CountryIndexModel.fromJson,
  ).getOrElse(() => fail('index.json does not decode'));
  final countries = index.toDomain().getOrElse(() => fail('no country'));

  test('the index is valid and lists the US first', () {
    expect(index.invalidCodes, isEmpty);
    expect(countries.items.map((c) => c.code), ['US']);
  });

  final models = {
    for (final country in countries.items)
      country: decodeJsonModel(
        File(AssetParkCatalogDataSource.assetKeyOf(country)).readAsStringSync(),
        ParkCatalogModel.fromJson,
      ).getOrElse(() => fail('${country.code} does not decode')),
  };
  final catalogs = <ParkCatalog>[
    for (final MapEntry(key: country, value: model) in models.entries)
      model.toDomain(country).getOrElse(() => fail('${country.code} invalid')),
  ];

  test("every park of every country's file is valid", () {
    for (final MapEntry(key: country, value: model) in models.entries) {
      expect(model.invalidParkIds(country), isEmpty, reason: country.code);
    }
  });

  test('park ids are unique across countries: progress is keyed by them', () {
    final ids = [
      for (final catalog in catalogs)
        for (final park in catalog.parks.items) park.id,
    ];
    expect(ids.toSet(), hasLength(ids.length));
  });

  test('a country with a flat map has an outline for every park region', () {
    for (final catalog in catalogs) {
      if (CountryMap.of(catalog.country) case Some(value: final map)) {
        final areas = [map.main, for (final inset in map.insets) inset.area];
        for (final park in catalog.parks.items) {
          expect(
            areas.any((area) => area.project(park.location).isSome()),
            isTrue,
            reason: '${park.id} is on no map',
          );
          for (final region in park.regions.items) {
            expect(
              areas.any((area) => area.outlines.containsKey(region.value)),
              isTrue,
              reason: '${park.id} ${region.value}',
            );
          }
        }
      }
    }
  });

  test('the parks that are not plainly "National Park" say what they are', () {
    final us = catalogs.first;
    expect(
      {
        for (final park in us.parks.items)
          if (park.designation != ParkDesignation.nationalPark)
            park.id.value: park.designation,
      },
      {
        'american-samoa': ParkDesignation.nationalParkOf,
        'redwood': ParkDesignation.nationalAndStateParks,
        for (final id in [
          'denali',
          'gates-of-the-arctic',
          'glacier-bay',
          'great-sand-dunes',
          'katmai',
          'lake-clark',
          'new-river-gorge',
          'wrangell-st-elias',
        ])
          id: ParkDesignation.nationalParkAndPreserve,
      },
    );
  });

  test('the US lists the 65 national parks, each with its Park Service id', () {
    final us = catalogs.first;
    expect(us.parks.length, 65);
    expect(
      us.parks.items.map((p) => p.name.value),
      containsAll([
        'Chiricahua',
        'Yellowstone',
        'American Samoa',
        'Ocmulgee Mounds',
      ]),
    );
    expect(us.parks.items.where((p) => p.sourceId('nps').isNone()), isEmpty);
  });
}

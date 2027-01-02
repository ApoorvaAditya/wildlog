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
    expect(countries.items.map((c) => c.code), ['US', 'CA']);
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
    expect(
      {
        for (final catalog in catalogs)
          for (final park in catalog.parks.items)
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
        'ca-kluane': ParkDesignation.nationalParkAndReserve,
        for (final id in [
          'akami-uapishku-kakkasuak-mealy-mountains',
          'gulf-islands',
          'gwaii-haanas',
          'mingan-archipelago',
          'naatsihchoh',
          'nahanni',
          'pacific-rim',
          'pituamkek',
          'sable-island',
          'thaidene-nene',
        ])
          'ca-$id': ParkDesignation.nationalParkReserve,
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

  // 37 national parks and 11 reserves, as Parks Canada counts them: Kluane,
  // which is both, is one of the reserves.
  test('Canada lists its 48 parks, each with its Parks Canada id', () {
    final canada = catalogs.last;
    expect(canada.parks.length, 48);
    expect(
      canada.parks.items.where(
        (p) => p.designation == ParkDesignation.nationalPark,
      ),
      hasLength(37),
    );
    expect(
      canada.parks.items.where((p) => !p.id.value.startsWith('ca-')),
      isEmpty,
    );
    expect(canada.parks.items.where((p) => p.sourceId('pc').isNone()), isEmpty);
    expect(canada.parks.items.where((p) => p.description.isNone()), isEmpty);
    // Commons has no good picture of it.
    expect(
      canada.parks.items.where((p) => p.photo.isNone()).map((p) => p.id.value),
      ['ca-tuktut-nogait'],
    );
  });

  // Accents written as letters of their own have no glyph in every font.
  test('every letter of a name is in the fonts as one character', () {
    final loose = RegExp(r'\p{M}', unicode: true);
    for (final catalog in catalogs) {
      for (final park in catalog.parks.items) {
        expect(park.name.value, isNot(matches(loose)));
      }
    }
  });
}

import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/datasources/asset_park_catalog_data_source.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

/// Checks the park data file that ships with the app.
void main() {
  final file = File(
    AssetParkCatalogDataSource.assetKeyOf(Country.unitedStates),
  );
  final model = decodeJsonModel(
    file.readAsStringSync(),
    ParkCatalogModel.fromJson,
  ).getOrElse(() => fail('us.json does not decode'));

  test('every US park is valid', () {
    expect(model.invalidParkIds, isEmpty);
  });

  test('lists the 64 national parks, each once', () {
    final catalog = model.toDomain().getOrElse(() => fail('invalid'));
    expect(catalog.parks.length, 64);
    expect(catalog.parks.items.map((p) => p.id).toSet(), hasLength(64));
    expect(
      catalog.parks.items.map((p) => p.name.value),
      containsAll(['Chiricahua', 'Yellowstone', 'American Samoa']),
    );
  });
}

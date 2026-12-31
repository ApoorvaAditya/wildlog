import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/data/datasources/asset_park_catalog_data_source.dart';
import 'package:wildlog/features/parks/data/datasources/park_progress_local_data_source_impl.dart';
import 'package:wildlog/features/parks/data/models/park_progress_model.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

import '../helpers.dart';

class _MockAssets extends Mock implements AssetReader;

void main() {
  group('AssetParkCatalogDataSource', () {
    late _MockAssets assets;

    setUp(() => assets = _MockAssets());

    test('reads assets/parks/<country>.json', () async {
      when(() => assets.readText('assets/parks/us.json')).thenAnswer(
        (_) async => Some(
          jsonEncode({
            'schemaVersion': 2,
            'country': 'US',
            'parks': <Object>[],
          }),
        ),
      );
      final model = await AssetParkCatalogDataSource(assets)
          .getCatalog(unitedStates);
      expect(model.map((m) => m.country), const Some('US'));
    });

    test('reads assets/parks/index.json', () async {
      when(() => assets.readText('assets/parks/index.json')).thenAnswer(
        (_) async => Some(
          jsonEncode({
            'schemaVersion': 1,
            'countries': [
              {'code': 'US', 'name': 'United States'},
            ],
          }),
        ),
      );
      final model = await AssetParkCatalogDataSource(assets).getIndex();
      expect(model.map((m) => m.countries.single.code), const Some('US'));
      when(() => assets.readText(any())).thenAnswer((_) async => const None());
      expect(await AssetParkCatalogDataSource(assets).getIndex(), const None());
    });

    test('is None when the asset is missing or not a catalog', () async {
      when(() => assets.readText(any())).thenAnswer((_) async => const None());
      final source = AssetParkCatalogDataSource(assets);
      expect(await source.getCatalog(unitedStates), const None());

      when(() => assets.readText(any()))
          .thenAnswer((_) async => const Some('{"parks": 3}'));
      expect(await source.getCatalog(unitedStates), const None());
    });
  });

  group('ParkProgressLocalDataSourceImpl', () {
    test('the storage key is pinned: it is on disk', () {
      expect(ParkProgressLocalDataSourceImpl.key, 'statuses');
    });

    test('round-trips progress', () async {
      final storage = FakeStorage();
      final source = ParkProgressLocalDataSourceImpl(storage);
      final model = ParkProgressModel.fromDomain(
        progressOf({'zion': ParkStatus.completed}),
      );
      expect(
        await source.getProgress(),
        const Right<Never, Option<Never>>(None()),
      );
      expect(await source.saveProgress(model), const Right<Never, Unit>(unit));
      expect(
        await source.getProgress(),
        Right<StorageFailure, Option<ParkProgressModel>>(Some(model)),
      );
    });

    test('reports unreadable data as corrupted', () async {
      final source = ParkProgressLocalDataSourceImpl(
        FakeStorage({'statuses': 'not json'}),
      );
      expect(
        await source.getProgress(),
        const Left<StorageFailure, Option<ParkProgressModel>>(
          StorageFailure.corrupted(),
        ),
      );
    });

    test('passes storage failures on', () async {
      final storage = FakeStorage()
        ..failAll(const Some(StorageFailure.unavailable()));
      final source = ParkProgressLocalDataSourceImpl(storage);
      expect(
        await source.getProgress(),
        const Left<StorageFailure, Option<ParkProgressModel>>(
          StorageFailure.unavailable(),
        ),
      );
    });
  });
}

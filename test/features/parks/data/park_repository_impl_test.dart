import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/data/datasources/park_catalog_data_source.dart';
import 'package:wildlog/features/parks/data/datasources/park_progress_local_data_source_impl.dart';
import 'package:wildlog/features/parks/data/models/country_index_model.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';
import 'package:wildlog/features/parks/data/repositories/park_repository_impl.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

import '../helpers.dart';

class _MockCatalogSource extends Mock implements ParkCatalogDataSource;

class _MockLogger extends Mock implements AppLogger;

ParkModel _modelOf({String id = 'zion', String name = 'Zion'}) => ParkModel(
  id: id,
  name: name,
  sources: const {'nps': 'zion'},
  regions: const ['US-UT'],
  location: const GeoPointModel(lat: 37.3, lng: -113.05),
  established: 1919,
  bestMonths: const [4, 10],
);

void main() {
  late _MockCatalogSource catalogSource;
  late FakeStorage storage;
  late _MockLogger logger;
  late ParkRepositoryImpl repository;

  setUpAll(() => registerFallbackValue(unitedStates));

  setUp(() {
    catalogSource = _MockCatalogSource();
    storage = FakeStorage();
    logger = _MockLogger();
    repository = ParkRepositoryImpl(
      catalogSource,
      ParkProgressLocalDataSourceImpl(storage),
      FakeClock(testNow),
      logger,
    );
  });

  group('getCountries', () {
    void indexIs(Option<CountryIndexModel> model) =>
        when(() => catalogSource.getIndex()).thenAnswer((_) async => model);

    test('returns the valid countries and reports the rest', () async {
      indexIs(
        const Some(
          CountryIndexModel(
            schemaVersion: 1,
            countries: [
              CountryEntryModel(code: 'US', name: 'United States'),
              CountryEntryModel(code: 'x', name: 'Bad'),
            ],
          ),
        ),
      );
      final countries = await repository.getCountries();
      expect(
        countries.map((c) => c.items.single),
        Right<ParkFailure, Country>(unitedStates),
      );
      verify(
        () => logger.warning(
          'Invalid countries left out',
          fields: {
            'codes': ['x'],
          },
        ),
      ).called(1);
    });

    test('fails when the index is missing or lists no valid country', () async {
      indexIs(const None());
      expect(
        await repository.getCountries(),
        const Left<ParkFailure, NonEmptyList<Country>>(
          ParkFailure.catalogUnavailable(),
        ),
      );
      indexIs(const Some(CountryIndexModel(schemaVersion: 1, countries: [])));
      expect(
        await repository.getCountries(),
        const Left<ParkFailure, NonEmptyList<Country>>(
          ParkFailure.catalogCorrupted(),
        ),
      );
      verifyNever(() => logger.warning(any(), fields: any(named: 'fields')));
    });
  });

  group('getCatalog', () {
    void catalogIs(Option<ParkCatalogModel> model) =>
        when(() => catalogSource.getCatalog(unitedStates))
            .thenAnswer((_) async => model);

    test('returns the valid parks', () async {
      catalogIs(
        Some(
          ParkCatalogModel(
            schemaVersion: 2,
            country: 'US',
            parks: [_modelOf()],
          ),
        ),
      );
      expect(
        await repository.getCatalog(unitedStates),
        Right<ParkFailure, ParkCatalog>(catalogOf([parkOf()])),
      );
      verifyNever(() => logger.warning(any(), fields: any(named: 'fields')));
    });

    test('reports parks left out', () async {
      catalogIs(
        Some(
          ParkCatalogModel(
            schemaVersion: 2,
            country: 'US',
            parks: [
              _modelOf(),
              _modelOf(id: 'bad', name: ''),
            ],
          ),
        ),
      );
      expect((await repository.getCatalog(unitedStates)).isRight(), isTrue);
      verify(
        () => logger.warning(
          'Invalid parks left out',
          fields: {
            'ids': ['bad'],
          },
        ),
      ).called(1);
    });

    test('fails when the file is missing', () async {
      catalogIs(const None());
      expect(
        await repository.getCatalog(unitedStates),
        const Left<ParkFailure, ParkCatalog>(ParkFailure.catalogUnavailable()),
      );
      verify(() => logger.error(any(), fields: any(named: 'fields'))).called(1);
    });

    test('fails when no park is valid', () async {
      catalogIs(
        Some(
          ParkCatalogModel(
            schemaVersion: 2,
            country: 'US',
            parks: [_modelOf(id: 'bad', name: '')],
          ),
        ),
      );
      expect(
        await repository.getCatalog(unitedStates),
        const Left<ParkFailure, ParkCatalog>(ParkFailure.catalogCorrupted()),
      );
    });
  });

  group('getProgress', () {
    test('is empty before anything is saved', () async {
      expect(
        await repository.getProgress(),
        const Right<ParkFailure, ParkProgress>(ParkProgress.empty),
      );
    });

    test('reports invalid entries it leaves out', () async {
      storage.data['statuses'] =
          '{"entries":{"zion":'
          '{"status":"gone","updatedAt":"2026-12-29T12:00:00Z"}}}';
      expect(
        await repository.getProgress(),
        const Right<ParkFailure, ParkProgress>(ParkProgress.empty),
      );
      verify(() => logger.warning('Invalid park statuses left out')).called(1);
    });

    test('maps storage failures', () async {
      storage.readFailure = const Some(StorageFailure.unavailable());
      expect(
        await repository.getProgress(),
        const Left<ParkFailure, ParkProgress>(ParkFailure.storage()),
      );
      storage.data['statuses'] = 'not json';
      storage.readFailure = const None();
      expect(
        await repository.getProgress(),
        const Left<ParkFailure, ParkProgress>(ParkFailure.corruptedProgress()),
      );
    });
  });

  group('setStatus', () {
    test('saves the status with the time it was set', () async {
      final expected = progressOf({'zion': ParkStatus.completed});
      expect(
        await repository.setStatus(parkIdOf('zion'), ParkStatus.completed),
        Right<ParkFailure, ParkProgress>(expected),
      );
      expect(
        await repository.getProgress(),
        Right<ParkFailure, ParkProgress>(expected),
      );
    });

    test('replaces unreadable progress instead of failing', () async {
      storage.data['statuses'] = 'not json';
      expect(
        await repository.setStatus(parkIdOf('zion'), ParkStatus.completed),
        Right<ParkFailure, ParkProgress>(
          progressOf({'zion': ParkStatus.completed}),
        ),
      );
    });

    test('fails when storage cannot be read', () async {
      storage.readFailure = const Some(StorageFailure.unavailable());
      expect(
        await repository.setStatus(parkIdOf('zion'), ParkStatus.completed),
        const Left<ParkFailure, ParkProgress>(ParkFailure.storage()),
      );
    });

    test('fails when storage cannot be written', () async {
      storage.writeFailure = const Some(StorageFailure.unavailable());
      expect(
        await repository.setStatus(parkIdOf('zion'), ParkStatus.completed),
        const Left<ParkFailure, ParkProgress>(ParkFailure.storage()),
      );
      verify(() => logger.error(any(that: startsWith('Failed to save'))))
          .called(1);
    });
  });
}

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/application/get_park_overview.dart';
import 'package:wildlog/features/parks/application/set_park_status.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/repositories/i_park_repository.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';

import '../helpers.dart';

class _MockRepository extends Mock implements IParkRepository;

void main() {
  late _MockRepository repository;

  setUp(() {
    repository = _MockRepository();
    registerFallbackValue(parkIdOf('zion'));
    registerFallbackValue(ParkStatus.completed);
  });

  group('GetCountries', () {
    test('reads the repository', () async {
      final countries = NonEmptyList.fromList([unitedStates])
          .getOrElse(() => fail('no country'));
      when(() => repository.getCountries())
          .thenAnswer((_) async => right(countries));
      expect(
        await GetCountries(repository)(const NoParams()),
        Right<ParkFailure, NonEmptyList<Country>>(countries),
      );
    });
  });

  group('GetParkOverview', () {
    test('combines the catalog and the progress', () async {
      final progress = progressOf({'zion': ParkStatus.completed});
      when(() => repository.getCatalog(unitedStates))
          .thenAnswer((_) async => right(catalogOf()));
      when(() => repository.getProgress())
          .thenAnswer((_) async => right(progress));

      expect(
        await GetParkOverview(repository)(unitedStates),
        Right<ParkFailure, ParkOverview>(
          ParkOverview(catalog: catalogOf(), progress: progress),
        ),
      );
    });

    test('stops at the first failure', () async {
      when(
        () => repository.getCatalog(unitedStates),
      ).thenAnswer((_) async => left(const ParkFailure.catalogUnavailable()));

      expect(
        await GetParkOverview(repository)(unitedStates),
        const Left<ParkFailure, ParkOverview>(ParkFailure.catalogUnavailable()),
      );
      verifyNever(() => repository.getProgress());
    });

    test('reports a progress failure', () async {
      when(
        () => repository.getCatalog(unitedStates),
      ).thenAnswer((_) async => right<ParkFailure, ParkCatalog>(catalogOf()));
      when(() => repository.getProgress())
          .thenAnswer((_) async => left(const ParkFailure.storage()));

      expect(
        await GetParkOverview(repository)(unitedStates),
        const Left<ParkFailure, ParkOverview>(ParkFailure.storage()),
      );
    });
  });

  test('SetParkStatus passes the change to the repository', () async {
    final progress = progressOf({'zion': ParkStatus.needToGoBack});
    when(() => repository.setStatus(parkIdOf('zion'), ParkStatus.needToGoBack))
        .thenAnswer((_) async => right<ParkFailure, ParkProgress>(progress));

    expect(
      await SetParkStatus(repository)(
        SetParkStatusParams(
          parkId: parkIdOf('zion'),
          status: ParkStatus.needToGoBack,
        ),
      ),
      Right<ParkFailure, ParkProgress>(progress),
    );
  });
}

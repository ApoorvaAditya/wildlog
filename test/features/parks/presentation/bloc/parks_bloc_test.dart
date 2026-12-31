import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/application/get_park_overview.dart';
import 'package:wildlog/features/parks/application/set_park_status.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';

import '../../helpers.dart';

class _MockCountries extends Mock implements GetCountries;

class _MockGet extends Mock implements GetParkOverview;

class _MockSet extends Mock implements SetParkStatus;

void main() {
  late _MockCountries getCountries;
  late _MockGet getOverview;
  late _MockSet setStatus;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(unitedStates);
    registerFallbackValue(
      SetParkStatusParams(
        parkId: parkIdOf('zion'),
        status: ParkStatus.completed,
      ),
    );
  });

  final canada = countryOf('CA', 'Canada');
  final countries = NonEmptyList.fromList([unitedStates, canada])
      .getOrElse(() => fail('no country'));
  setUp(() {
    getCountries = _MockCountries();
    when(() => getCountries(any())).thenAnswer((_) async => right(countries));
    getOverview = _MockGet();
    setStatus = _MockSet();
  });

  ParksBloc build() => ParksBloc(getCountries, getOverview, setStatus);

  final overview = overviewOf();
  final canadaOverview = ParkOverview(
    catalog: ParkCatalog(
      country: canada,
      parks: NonEmptyList.fromList([
        parkOf(
          id: 'ca-banff',
          name: 'Banff',
          regions: ['CA-AB'],
          country: canada,
        ),
      ]).getOrElse(() => fail('no park')),
    ),
    progress: progressOf({}),
  );
  ParksState loaded(ParkOverview overview, [Option<ParkFailure>? failure]) =>
      ParksState.loaded(
        countries: countries,
        overview: overview,
        saveFailure: failure ?? const None(),
      );
  final completed = progressOf({'zion': ParkStatus.completed});

  blocTest<ParksBloc, ParksState>(
    'loads the countries and the first one',
    setUp: () =>
        when(() => getOverview(any())).thenAnswer((_) async => right(overview)),
    build: build,
    act: (bloc) => bloc.add(const ParksEvent.started()),
    expect: () => [const ParksState.loading(), loaded(overview)],
    verify: (_) => verify(() => getOverview(unitedStates)).called(1),
  );

  blocTest<ParksBloc, ParksState>(
    'shows an error when the countries fail to load',
    setUp: () => when(() => getCountries(any()))
        .thenAnswer((_) async => left(const ParkFailure.catalogCorrupted())),
    build: build,
    act: (bloc) => bloc.add(const ParksEvent.started()),
    expect: () => [
      const ParksState.loading(),
      const ParksState.error(ParkFailure.catalogCorrupted()),
    ],
  );

  blocTest<ParksBloc, ParksState>(
    'choosing another country loads its parks',
    setUp: () =>
        when(() => getOverview(canada))
            .thenAnswer((_) async => right(canadaOverview)),
    build: build,
    seed: () => loaded(overview),
    act: (bloc) => bloc
      ..add(ParksEvent.countryChosen(unitedStates))
      ..add(ParksEvent.countryChosen(canada)),
    expect: () => [const ParksState.loading(), loaded(canadaOverview)],
  );

  blocTest<ParksBloc, ParksState>(
    'a country that fails to load shows an error',
    setUp: () => when(() => getOverview(canada))
        .thenAnswer((_) async => left(const ParkFailure.catalogUnavailable())),
    build: build,
    seed: () => loaded(overview),
    act: (bloc) => bloc.add(ParksEvent.countryChosen(canada)),
    expect: () => [
      const ParksState.loading(),
      const ParksState.error(ParkFailure.catalogUnavailable()),
    ],
  );

  blocTest<ParksBloc, ParksState>(
    'ignores a country while nothing is shown',
    build: build,
    act: (bloc) => bloc.add(ParksEvent.countryChosen(canada)),
    expect: () => <ParksState>[],
  );

  blocTest<ParksBloc, ParksState>(
    'shows an error when loading fails',
    setUp: () => when(() => getOverview(any())).thenAnswer(
      (_) async => left<ParkFailure, ParkOverview>(
        const ParkFailure.catalogUnavailable(),
      ),
    ),
    build: build,
    act: (bloc) => bloc.add(const ParksEvent.started()),
    expect: () => [
      const ParksState.loading(),
      const ParksState.error(ParkFailure.catalogUnavailable()),
    ],
  );

  blocTest<ParksBloc, ParksState>(
    'a saved status shows at once',
    setUp: () => when(() => setStatus(any()))
        .thenAnswer((_) async => right<ParkFailure, ParkProgress>(completed)),
    build: build,
    seed: () => loaded(overview),
    act: (bloc) => bloc.add(
      ParksEvent.statusChanged(
        parkId: parkIdOf('zion'),
        status: ParkStatus.completed,
      ),
    ),
    expect: () => [loaded(overview.copyWith(progress: completed))],
  );

  blocTest<ParksBloc, ParksState>(
    'a failed save keeps the last statuses and reports the failure',
    setUp: () => when(() => setStatus(any())).thenAnswer(
      (_) async => left<ParkFailure, ParkProgress>(const ParkFailure.storage()),
    ),
    build: build,
    seed: () => loaded(overview),
    act: (bloc) => bloc.add(
      ParksEvent.statusChanged(
        parkId: parkIdOf('zion'),
        status: ParkStatus.completed,
      ),
    ),
    expect: () => [loaded(overview, const Some(ParkFailure.storage()))],
  );

  for (final seed in [
    const ParksState.initial(),
    const ParksState.loading(),
    const ParksState.error(ParkFailure.storage()),
  ]) {
    blocTest<ParksBloc, ParksState>(
      'ignores a status change while $seed',
      build: build,
      seed: () => seed,
      act: (bloc) => bloc.add(
        ParksEvent.statusChanged(
          parkId: parkIdOf('zion'),
          status: ParkStatus.completed,
        ),
      ),
      expect: () => <ParksState>[],
      verify: (_) => verifyNever(() => setStatus(any())),
    );
  }
}

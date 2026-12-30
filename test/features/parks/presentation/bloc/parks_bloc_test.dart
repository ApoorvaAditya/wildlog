import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/application/get_park_overview.dart';
import 'package:wildlog/features/parks/application/set_park_status.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';

import '../../helpers.dart';

class _MockGet extends Mock implements GetParkOverview;

class _MockSet extends Mock implements SetParkStatus;

void main() {
  late _MockGet getOverview;
  late _MockSet setStatus;

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(
      SetParkStatusParams(
        parkId: parkIdOf('zion'),
        status: ParkStatus.completed,
      ),
    );
  });

  setUp(() {
    getOverview = _MockGet();
    setStatus = _MockSet();
  });

  ParksBloc build() => ParksBloc(getOverview, setStatus);

  final overview = overviewOf();
  final completed = progressOf({'zion': ParkStatus.completed});

  blocTest<ParksBloc, ParksState>(
    'loads the overview',
    setUp: () =>
        when(() => getOverview(any())).thenAnswer((_) async => right(overview)),
    build: build,
    act: (bloc) => bloc.add(const ParksEvent.started()),
    expect: () => [
      const ParksState.loading(),
      ParksState.loaded(overview: overview),
    ],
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
    seed: () => ParksState.loaded(overview: overview),
    act: (bloc) => bloc.add(
      ParksEvent.statusChanged(
        parkId: parkIdOf('zion'),
        status: ParkStatus.completed,
      ),
    ),
    expect: () => [
      ParksState.loaded(overview: overview.copyWith(progress: completed)),
    ],
  );

  blocTest<ParksBloc, ParksState>(
    'a failed save keeps the last statuses and reports the failure',
    setUp: () => when(() => setStatus(any())).thenAnswer(
      (_) async => left<ParkFailure, ParkProgress>(const ParkFailure.storage()),
    ),
    build: build,
    seed: () => ParksState.loaded(overview: overview),
    act: (bloc) => bloc.add(
      ParksEvent.statusChanged(
        parkId: parkIdOf('zion'),
        status: ParkStatus.completed,
      ),
    ),
    expect: () => [
      ParksState.loaded(
        overview: overview,
        saveFailure: const Some(ParkFailure.storage()),
      ),
    ],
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

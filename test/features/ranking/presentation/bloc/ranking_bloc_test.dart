import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/ranking/application/change_ranking.dart';
import 'package:wildlog/features/ranking/application/get_rankings.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';

import '../../helpers.dart';

class _MockGet extends Mock implements GetRankings;

class _MockChange extends Mock implements ChangeRanking;

void main() {
  late _MockGet getRankings;
  late _MockChange changeRanking;

  final move = movedOf('yosemite', 'zion', ['zion', 'yosemite']);
  final moveEvent = RankingEvent.changed(country: us, change: move);
  final saved = rankingsOf(['yosemite', 'zion']);
  const storage = RankingFailure.storage();
  final before = RankingState.loaded(rankings: rankingsOf(['zion']));
  final pending = RankingState.loaded(
    rankings: rankingsOf(['zion']),
    pending: Some((country: us, order: orderOf(['yosemite', 'zion']))),
  );

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(ChangeRankingParams(country: us, change: move));
  });

  setUp(() {
    getRankings = _MockGet();
    changeRanking = _MockChange();
  });

  RankingBloc build() => RankingBloc(getRankings, changeRanking);

  void loads(Either<RankingFailure, ParkRankings> result) =>
      when(() => getRankings(any())).thenAnswer((_) async => result);

  void changes(Either<RankingFailure, ParkRankings> result) =>
      when(() => changeRanking(any())).thenAnswer((_) async => result);

  blocTest<RankingBloc, RankingState>(
    'loads the rankings',
    setUp: () => loads(right(saved)),
    build: build,
    act: (bloc) => bloc.add(const RankingEvent.started()),
    expect: () => [
      const RankingState.loading(),
      RankingState.loaded(rankings: saved),
    ],
  );

  blocTest<RankingBloc, RankingState>(
    'starts over from nothing when the stored ranking is unreadable',
    setUp: () => loads(left(const RankingFailure.corrupted())),
    build: build,
    act: (bloc) => bloc.add(const RankingEvent.started()),
    expect: () => const [
      RankingState.loading(),
      RankingState.loaded(
        rankings: ParkRankings.empty,
        loadFailure: Some(RankingFailure.corrupted()),
      ),
    ],
  );

  blocTest<RankingBloc, RankingState>(
    'fails when the store cannot be read',
    setUp: () => loads(left(storage)),
    build: build,
    act: (bloc) => bloc.add(const RankingEvent.started()),
    expect: () => const [RankingState.loading(), RankingState.error(storage)],
  );

  blocTest<RankingBloc, RankingState>(
    'shows a change at once, then what was saved',
    setUp: () => changes(right(saved)),
    build: build,
    seed: () => before,
    act: (bloc) => bloc.add(moveEvent),
    expect: () => [pending, RankingState.loaded(rankings: saved)],
  );

  blocTest<RankingBloc, RankingState>(
    'takes a change back when it cannot be saved, each time',
    setUp: () => changes(left(storage)),
    build: build,
    seed: () => before,
    act: (bloc) => bloc
      ..add(moveEvent)
      ..add(moveEvent),
    expect: () {
      final failed = RankingState.loaded(
        rankings: rankingsOf(['zion']),
        saveFailure: const Some(storage),
      );
      // The failure is forgotten while saving, so that it is reported again.
      return [pending, failed, pending, failed];
    },
  );

  blocTest<RankingBloc, RankingState>(
    'does not save a change that changes nothing',
    build: build,
    seed: () => before,
    act: (bloc) => bloc.add(
      RankingEvent.changed(
        country: us,
        change: movedOf('zion', null, ['zion']),
      ),
    ),
    expect: () => const <RankingState>[],
    verify: (_) => verifyNever(() => changeRanking(any())),
  );

  for (final state in const [
    RankingState.initial(),
    RankingState.loading(),
    RankingState.error(storage),
  ]) {
    blocTest<RankingBloc, RankingState>(
      'ignores changes while $state',
      build: build,
      seed: () => state,
      act: (bloc) => bloc.add(moveEvent),
      expect: () => const <RankingState>[],
      verify: (_) => verifyNever(() => changeRanking(any())),
    );
  }

  test('shows the saved order of countries that are not being saved', () {
    final state = RankingLoaded(
      rankings: rankingsOf(['zion']),
      pending: Some((country: us, order: orderOf(['yosemite']))),
    );
    expect(state.orderOf(us), orderOf(['yosemite']));
    expect(
      RankingLoaded(rankings: rankingsOf(['zion'])).orderOf(us),
      orderOf(['zion']),
    );
  });
}

import 'package:bloc_test/bloc_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/ranking/domain/entities/park_ranking.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';

import '../parks/helpers.dart';

/// A [RankingBloc] whose state the test sets.
class MockRankingBloc extends MockBloc<RankingEvent, RankingState>
    implements RankingBloc;

/// A ranking bloc that starts in [state] and then emits [stream].
MockRankingBloc rankingBlocWith(
  RankingState state, {
  Stream<RankingState>? stream,
}) {
  final bloc = MockRankingBloc();
  whenListen(
    bloc,
    stream ?? const Stream<RankingState>.empty(),
    initialState: state,
  );
  return bloc;
}

/// The United States' code.
final CountryCode us = CountryCode.of(unitedStates);

/// The order of the parks with [ids].
RankingOrder orderOf(List<String> ids) => RankingOrder.of(ids.map(parkIdOf));

/// Moving the park [id] in front of [before] (or to the end) while the parks
/// [shown] are on screen.
RankingChange movedOf(String id, String? before, List<String> shown) =>
    RankingChange.moved(
      shown: [...shown.map(parkIdOf)],
      parkId: parkIdOf(id),
      before: Option.fromNullable(before).map(parkIdOf),
    );

/// Rankings in which the US parks with [ids] are ranked, in that order.
ParkRankings rankingsOf(List<String> ids) => ParkRankings(
  byCountry: {us: ParkRanking(order: orderOf(ids), updatedAt: testNow)},
);

/// The ranking once loaded with [ids] ranked.
RankingState rankedOf([
  List<String> ids = const [],
  Option<RankingFailure> loadFailure = const None(),
]) => RankingState.loaded(rankings: rankingsOf(ids), loadFailure: loadFailure);

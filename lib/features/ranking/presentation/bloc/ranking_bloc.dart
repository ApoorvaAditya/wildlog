import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/ranking/application/change_ranking.dart';
import 'package:wildlog/features/ranking/application/get_rankings.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/value_objects/country_code.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';

part 'ranking_bloc.freezed.dart';
part 'ranking_event.dart';
part 'ranking_state.dart';

/// The user's rankings of every country, so that choosing another country
/// needs no loading.
///
/// A change shows at once, so that a dragged row stays where it was dropped,
/// and is taken back if it cannot be saved. Events run [sequential]ly so two
/// quick changes cannot overwrite each other.
@injectable
class RankingBloc extends Bloc<RankingEvent, RankingState> {
  /// Creates the bloc. Dispatch [RankingEvent.started] to load the rankings.
  new(this._getRankings, this._changeRanking)
    : super(const RankingState.initial()) {
    on<RankingEvent>(_onEvent, transformer: sequential());
  }

  final GetRankings _getRankings;
  final ChangeRanking _changeRanking;

  Future<void> _onEvent(RankingEvent event, Emitter<RankingState> emit) =>
      switch (event) {
        RankingStarted() => _onStarted(emit),
        RankingChanged(:final country, :final change) => _onChanged(
          country,
          change,
          emit,
        ),
      };

  Future<void> _onStarted(Emitter<RankingState> emit) async {
    emit(const RankingState.loading());
    final result = await _getRankings(const NoParams());
    emit(
      result.match(
        (failure) => switch (failure) {
          // Nothing of it can be shown; the next change replaces it.
          RankingCorrupted() => RankingState.loaded(
            rankings: ParkRankings.empty,
            loadFailure: Some(failure),
          ),
          RankingStorageFailure() => RankingState.error(failure),
        },
        (rankings) => RankingState.loaded(rankings: rankings),
      ),
    );
  }

  // A ranking can only be changed while it is shown.
  Future<void> _onChanged(
    CountryCode country,
    RankingChange change,
    Emitter<RankingState> emit,
  ) => switch (state) {
    final RankingLoaded current => _save(current, country, change, emit),
    RankingInitial() ||
    RankingLoading() ||
    RankingError() => Future<void>.value(),
  };

  Future<void> _save(
    RankingLoaded current,
    CountryCode country,
    RankingChange change,
    Emitter<RankingState> emit,
  ) async {
    final order = current.orderOf(country);
    final changed = order.apply(change);
    if (changed == order) return;
    // Forgetting the last failure lets the same one be reported again.
    final shown = current.copyWith(
      saveFailure: const None(),
      pending: Some((country: country, order: changed)),
    );
    emit(shown);
    final result = await _changeRanking(
      ChangeRankingParams(country: country, change: change),
    );
    emit(
      result.match(
        // Back to the last saved ranking, and say why.
        (failure) => current.copyWith(saveFailure: Some(failure)),
        (rankings) => RankingState.loaded(rankings: rankings),
      ),
    );
  }
}

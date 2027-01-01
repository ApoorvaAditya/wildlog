part of 'ranking_bloc.dart';

/// An order that is shown but not saved yet.
typedef PendingOrder = ({CountryCode country, RankingOrder order});

/// Every state of the ranking.
@freezed
sealed class RankingState with _$RankingState {
  const new _();

  /// Nothing requested yet.
  const factory initial() = RankingInitial;

  /// The rankings are being loaded.
  const factory loading() = RankingLoading;

  /// [rankings] are what is saved, with the change being saved in [pending].
  /// [saveFailure] is set when the last change could not be saved, and
  /// [loadFailure] while a stored ranking that could not be read has not been
  /// replaced.
  const factory loaded({
    required ParkRankings rankings,
    @Default(None()) Option<PendingOrder> pending,
    @Default(None()) Option<RankingFailure> saveFailure,
    @Default(None()) Option<RankingFailure> loadFailure,
  }) = RankingLoaded;

  /// The rankings could not be read. Dispatch [RankingEvent.started] to
  /// retry.
  const factory error(RankingFailure failure) = RankingError;
}

/// What a loaded ranking shows.
extension RankingLoadedOrder on RankingLoaded {
  /// The order of [country]'s parks, the one being saved if there is one.
  RankingOrder orderOf(CountryCode country) => switch (pending) {
    Some(value: final shown) when shown.country == country => shown.order,
    _ => rankings.orderOf(country),
  };
}

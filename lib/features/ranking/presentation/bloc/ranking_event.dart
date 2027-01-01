part of 'ranking_bloc.dart';

/// Inputs to [RankingBloc].
@freezed
sealed class RankingEvent with _$RankingEvent {
  /// Load (or reload after an error) the rankings.
  const factory started() = RankingStarted;

  /// The user changed the ranking of [country].
  const factory changed({
    required CountryCode country,
    required RankingChange change,
  }) = RankingChanged;
}

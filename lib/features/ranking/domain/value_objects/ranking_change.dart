import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';

part 'ranking_change.freezed.dart';

/// One thing the user does to a ranking. Places are named by the park that is
/// to come after, never by a number: a ranking can hold parks that are not on
/// screen, which would shift every number.
@freezed
sealed class RankingChange with _$RankingChange {
  /// Puts [parkId] at the end of the ranking.
  const factory added(ParkId parkId) = RankingParkAdded;

  /// Takes [parkId] out of the ranking.
  const factory removed(ParkId parkId) = RankingParkRemoved;

  /// Moves [parkId] right in front of [before], or to the end with `None`.
  const factory moved({
    required ParkId parkId,
    required Option<ParkId> before,
  }) = RankingParkMoved;
}

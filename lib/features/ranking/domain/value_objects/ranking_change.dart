import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';

part 'ranking_change.freezed.dart';

/// One thing the user does to a ranking. Places are named by the park that is
/// to come after, never by a number: a ranking can hold parks that are not on
/// screen, which would shift every number.
@freezed
sealed class RankingChange with _$RankingChange {
  /// Moves [parkId] right in front of [before], or to the end with `None`.
  ///
  /// [shown] is the order that was on screen. It can name parks the ranking
  /// does not hold yet, so the change carries it for them to be saved too.
  const factory moved({
    required List<ParkId> shown,
    required ParkId parkId,
    required Option<ParkId> before,
  }) = RankingParkMoved;
}

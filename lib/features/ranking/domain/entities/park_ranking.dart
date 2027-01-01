import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';

part 'park_ranking.freezed.dart';

/// The user's ranking of one country's parks, and when they last changed it.
/// [updatedAt] lets sync keep the latest edit (ADR 22).
@freezed
abstract class ParkRanking with _$ParkRanking {
  /// Creates a ranking.
  const factory({required RankingOrder order, required DateTime updatedAt}) =
      _ParkRanking;
}

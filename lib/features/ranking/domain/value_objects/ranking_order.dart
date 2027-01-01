import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';

part 'ranking_order.freezed.dart';

/// The parks the user ranked, best first. A park appears at most once.
@Freezed(copyWith: false)
abstract class RankingOrder with _$RankingOrder {
  const new _();

  const factory _internal(List<ParkId> parkIds) = _RankingOrder;

  /// The order of [parkIds]. A park named twice keeps its first place.
  // Not a constructor: a validated type has no public one with arguments.
  // ignore: prefer_constructors_over_static_methods
  static RankingOrder of(Iterable<ParkId> parkIds) =>
      RankingOrder._internal(List.unmodifiable(<ParkId>{...parkIds}));

  /// Nothing ranked.
  static const RankingOrder empty = RankingOrder._internal([]);

  /// This order after [change]. A change that does not apply (adding a ranked
  /// park, moving or removing one that is not ranked) changes nothing.
  RankingOrder apply(RankingChange change) => switch (change) {
    RankingParkAdded(:final parkId) => RankingOrder.of([...parkIds, parkId]),
    RankingParkRemoved(:final parkId) => RankingOrder.of(
      parkIds.where((id) => id != parkId),
    ),
    RankingParkMoved(:final parkId, :final before) => _move(
      parkId,
      before.toNullable(),
    ),
  };

  RankingOrder _move(ParkId parkId, ParkId? before) {
    if (!parkIds.contains(parkId) || parkId == before) return this;
    final rest = [...parkIds]..remove(parkId);
    final at = before == null ? -1 : rest.indexOf(before);
    rest.insert(at < 0 ? rest.length : at, parkId);
    return RankingOrder.of(rest);
  }
}

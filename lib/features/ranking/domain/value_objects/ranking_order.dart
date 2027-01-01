import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';

part 'ranking_order.freezed.dart';

/// The parks in the order the user put them, best first. A park appears at
/// most once.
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

  /// The parks of [visited] as they are shown: those with a place here, in
  /// that order, then the others in the order [visited] gives them. Parks
  /// that are not in [visited] are left out, and keep their place here.
  List<ParkId> arrange(Iterable<ParkId> visited) {
    final left = {...visited};
    return [
      for (final id in parkIds)
        if (left.remove(id)) id,
      ...left,
    ];
  }

  /// This order after [change]. A move that leaves the screen as it was
  /// changes nothing.
  RankingOrder apply(RankingChange change) => switch (change) {
    RankingParkMoved(:final shown, :final parkId, :final before) => _move(
      RankingOrder.of(shown),
      parkId,
      before.toNullable(),
    ),
  };

  RankingOrder _move(RankingOrder shown, ParkId parkId, ParkId? before) {
    if (!shown.parkIds.contains(parkId) || parkId == before) return this;
    final rest = [...shown.parkIds]..remove(parkId);
    final at = before == null ? -1 : rest.indexOf(before);
    rest.insert(at < 0 ? rest.length : at, parkId);
    if (RankingOrder.of(rest) == shown) return this;
    // The parks on screen take, in their new order, the places they hold
    // together, so a park that is hidden stays exactly where it was.
    final onScreen = rest.toSet();
    final next = rest.iterator;
    return RankingOrder.of([
      for (final id in <ParkId>{...parkIds, ...shown.parkIds})
        if (onScreen.contains(id)) (next..moveNext()).current else id,
    ]);
  }
}

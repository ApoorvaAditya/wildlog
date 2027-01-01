import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

part 'park_visit_facts.freezed.dart';

/// What the visits say about one park: where it comes in the order the user
/// first saw their parks, how often they went and for how many days. Worked
/// out from the visits, never stored.
@Freezed(copyWith: false)
abstract class ParkVisitFacts with _$ParkVisitFacts {
  const factory _internal({
    required int order,
    required int visits,
    required int days,
  }) = _ParkVisitFacts;

  const new _();

  /// The facts of the park with id [parkId], or `None` when [visits] holds
  /// none to it. The order counts the parks of [catalog] only; parks first
  /// visited on the same day are ordered by id, so the numbers never move
  /// between runs.
  static Option<ParkVisitFacts> of(
    ParkId parkId,
    ParkCatalog catalog,
    List<Visit> visits,
  ) {
    final here = [
      for (final visit in visits)
        if (visit.parkId == parkId) visit,
    ];
    final parks = {for (final park in catalog.parks.items) park.id};
    if (here.isEmpty || !parks.contains(parkId)) return const None();
    final byDay =
        [
          for (final visit in visits)
            if (parks.contains(visit.parkId)) visit,
        ]..sort((a, b) {
          final days = a.dates.first.compareTo(b.dates.first);
          return days != 0 ? days : a.parkId.value.compareTo(b.parkId.value);
        });
    // A set keeps the order in which the parks first appear.
    final inOrder = {for (final visit in byDay) visit.parkId}.toList();
    final totals = VisitTotals.of(here);
    return Some(
      ParkVisitFacts._internal(
        order: inOrder.indexOf(parkId) + 1,
        visits: totals.visits,
        days: totals.days,
      ),
    );
  }
}

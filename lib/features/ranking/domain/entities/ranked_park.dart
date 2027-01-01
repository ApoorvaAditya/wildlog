import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_order.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

part 'ranked_park.freezed.dart';

/// A park the user has been to, as the ranking shows it (ADR 25): how often,
/// and for how many days altogether. Worked out, never stored.
@freezed
abstract class RankedPark with _$RankedPark {
  /// Creates a row of the ranking.
  const factory({
    required Park park,
    required int visitCount,
    required int dayCount,
  }) = _RankedPark;

  const new _();

  /// The visited parks of [overview], in the order to show them: by [order],
  /// then the parks without a place in it by the day of their first visit,
  /// those with no logged visit last, and by name within a day.
  ///
  /// Visited means the status says so, or a visit is logged.
  static List<RankedPark> listOf({
    required ParkOverview overview,
    required List<Visit> visits,
    required RankingOrder order,
  }) {
    final byPark = <ParkId, List<Visit>>{};
    for (final visit in visits) {
      (byPark[visit.parkId] ??= []).add(visit);
    }
    final visited =
        [
          for (final park in overview.catalog.parks.items)
            if (overview.statusOf(park).isVisited ||
                byPark.containsKey(park.id))
              (park: park, first: _firstDay(byPark[park.id] ?? const [])),
        ]..sort((a, b) {
          final byDay = _compareDays(a.first, b.first);
          return byDay != 0
              ? byDay
              : SearchText.of(a.park.name.value)
                    .compareTo(SearchText.of(b.park.name.value));
        });
    final parks = {for (final entry in visited) entry.park.id: entry.park};
    return [
      for (final id in order.arrange(parks.keys))
        if (parks[id] case final Park park)
          RankedPark(
            park: park,
            visitCount: byPark[id]?.length ?? 0,
            dayCount: (byPark[id] ?? const <Visit>[]).fold(
              0,
              (days, visit) => days + visit.dates.dayCount,
            ),
          ),
    ];
  }

  /// The place, from 1, of the park with id [parkId] in [listOf], or `None`
  /// when it is not in it.
  static Option<int> rankOf(
    ParkId parkId, {
    required ParkOverview overview,
    required List<Visit> visits,
    required RankingOrder order,
  }) {
    final at = listOf(
      overview: overview,
      visits: visits,
      order: order,
    ).indexWhere((entry) => entry.park.id == parkId);
    return at < 0 ? const None() : Some(at + 1);
  }

  static CalendarDate? _firstDay(List<Visit> visits) => visits.fold(
    null,
    (first, visit) => first == null || visit.dates.first.isBefore(first)
        ? visit.dates.first
        : first,
  );

  /// Earlier days first, no day last.
  static int _compareDays(CalendarDate? a, CalendarDate? b) => switch ((a, b)) {
    (null, null) => 0,
    (null, _) => 1,
    (_, null) => -1,
    (final CalendarDate a, final CalendarDate b) => a.compareTo(b),
  };
}

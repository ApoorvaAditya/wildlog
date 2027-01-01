import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/features/stats/domain/entities/park_area.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/domain/entities/year_in_review.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

part 'park_stats.freezed.dart';

/// What the user has done in one country's parks: totals, each year and the
/// milestones. Worked out from their statuses and visits, never stored.
@Freezed(copyWith: false)
abstract class ParkStats with _$ParkStats {
  const factory _internal({
    required int parksVisited,
    required int parksCompleted,
    required int parksTotal,
    required VisitTotals totals,
    required List<YearInReview> years,
    required List<Milestone> milestones,
  }) = _ParkStats;

  const new _();

  /// The stats of [overview]'s parks. Visits to parks of other countries
  /// are left out. [years] are newest first.
  // ignore: prefer_constructors_over_static_methods (worked out from statuses and visits; a public constructor would let any numbers in)
  static ParkStats of(ParkOverview overview, List<Visit> visits) {
    final parks = {
      for (final park in overview.catalog.parks.items) park.id: park,
    };
    final mine = [
      for (final visit in visits)
        if (parks.containsKey(visit.parkId)) visit,
    ]..sort((a, b) => a.dates.first.compareTo(b.dates.first));

    // The year of each park's first visit, in the order they came.
    final firstYear = <ParkId, int>{};
    for (final visit in mine) {
      firstYear.putIfAbsent(visit.parkId, () => _yearOf(visit));
    }
    final byYear = <int, List<Visit>>{};
    for (final visit in mine) {
      (byYear[_yearOf(visit)] ??= []).add(visit);
    }
    final years = [
      for (final MapEntry(key: year, value: inYear) in byYear.entries)
        YearInReview.of(
          year: year,
          visits: inYear,
          newParks: [
            for (final MapEntry(key: id, value: first) in firstYear.entries)
              if (first == year) ?parks[id],
          ],
        ),
    ]..sort((a, b) => b.year - a.year);

    final counts = overview.counts;
    final visited = overview.visitedCount;
    final completed = counts[ParkStatus.completed] ?? 0;
    final totals = VisitTotals.of(mine);
    return ParkStats._internal(
      parksVisited: visited,
      parksCompleted: completed,
      parksTotal: overview.totalCount,
      totals: totals,
      years: years,
      milestones: Milestone.all(
        parksVisited: visited,
        parksCompleted: completed,
        parksTotal: overview.totalCount,
        totals: totals,
        areas: _areasOf(overview),
      ),
    );
  }

  /// How many parks each area has, and how many of them were visited. An
  /// area without parks is left out.
  static Map<ParkArea, ({int visited, int total})> _areasOf(
    ParkOverview overview,
  ) {
    final parks = <ParkArea, List<Park>>{};
    for (final park in overview.catalog.parks.items) {
      if (ParkArea.of(park) case Some(value: final area)) {
        (parks[area] ??= []).add(park);
      }
    }
    return {
      for (final MapEntry(key: area, value: inArea) in parks.entries)
        area: (
          visited: inArea
              .where((park) => overview.statusOf(park).isVisited)
              .length,
          total: inArea.length,
        ),
    };
  }

  static int _yearOf(Visit visit) => visit.dates.first.utcMidnight.year;
}

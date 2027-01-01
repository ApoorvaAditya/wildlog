import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/stats/domain/entities/park_area.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';

part 'milestone.freezed.dart';

/// What a milestone counts.
enum MilestoneKind {
  /// Parks the user has been to.
  parksVisited,

  /// Parks of the lower 48 states the user has been to.
  lower48Parks,

  /// Parks of Alaska the user has been to.
  alaskaParks,

  /// Island parks the user has been to.
  islandParks,

  /// Parks the user marked completed.
  parksCompleted,

  /// Visits with a passport stamp.
  stamps,

  /// Visits with a magnet.
  magnets,

  /// Nights spent on visits.
  nights,
}

/// A goal, such as 25 parks visited, and how far the user has got.
@Freezed(copyWith: false)
abstract class Milestone with _$Milestone {
  const factory _internal({
    required MilestoneKind kind,
    required int target,
    required int current,

    /// Whether the goal is all the parks there are, of the country or of one
    /// of its areas.
    required bool isEveryPark,
  }) = _Milestone;

  const new _();

  /// Park counts that make a milestone, when the country has that many.
  static const List<int> parkTargets = [1, 10, 25, 50];

  /// Stamp counts that make a milestone.
  static const List<int> stampTargets = [10, 25, 50];

  /// Magnet counts that make a milestone.
  static const List<int> magnetTargets = [10, 25];

  /// Night counts that make a milestone.
  static const List<int> nightTargets = [30, 100];

  /// Every milestone, in the order they are shown. The park ones stop at the
  /// country's [parksTotal], which is a milestone of its own. [areas] has the
  /// visited and total parks of each area; visiting them all is a milestone.
  static List<Milestone> all({
    required int parksVisited,
    required int parksCompleted,
    required int parksTotal,
    required VisitTotals totals,
    Map<ParkArea, ({int visited, int total})> areas = const {},
  }) {
    Milestone of(MilestoneKind kind, int target, int current) =>
        Milestone._internal(
          kind: kind,
          target: target,
          current: current,
          isEveryPark: false,
        );
    Milestone everyPark(MilestoneKind kind, int current, int total) =>
        Milestone._internal(
          kind: kind,
          target: total,
          current: current,
          isEveryPark: true,
        );
    return [
      for (final target in parkTargets)
        if (target < parksTotal)
          of(MilestoneKind.parksVisited, target, parksVisited),
      for (final area in ParkArea.values)
        if (areas[area] case (:final visited, :final total))
          everyPark(_kindOf(area), visited, total),
      everyPark(MilestoneKind.parksVisited, parksVisited, parksTotal),
      everyPark(MilestoneKind.parksCompleted, parksCompleted, parksTotal),
      for (final target in stampTargets)
        of(MilestoneKind.stamps, target, totals.stamps),
      for (final target in magnetTargets)
        of(MilestoneKind.magnets, target, totals.magnets),
      for (final target in nightTargets)
        of(MilestoneKind.nights, target, totals.nights),
    ];
  }

  static MilestoneKind _kindOf(ParkArea area) => switch (area) {
    ParkArea.lower48 => MilestoneKind.lower48Parks,
    ParkArea.alaska => MilestoneKind.alaskaParks,
    ParkArea.islands => MilestoneKind.islandParks,
  };

  /// Whether the user has reached it.
  bool get isEarned => current >= target;

  /// How many are left to reach it; 0 once earned.
  int get remaining => isEarned ? 0 : target - current;
}

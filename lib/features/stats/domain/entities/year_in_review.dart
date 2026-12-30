import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

part 'year_in_review.freezed.dart';

/// One year of visits: the parks seen for the first time and the year's
/// totals. A visit belongs to the year it started in.
@Freezed(copyWith: false)
abstract class YearInReview with _$YearInReview {
  const factory _internal({
    required int year,
    required List<Park> newParks,
    required VisitTotals totals,
  }) = _YearInReview;

  const new _();

  /// The review of [year] from its [visits] and the parks first visited in
  /// it, in the order they were first visited.
  // ignore: prefer_constructors_over_static_methods (worked out from visits; a public constructor would let any totals in)
  static YearInReview of({
    required int year,
    required List<Visit> visits,
    required List<Park> newParks,
  }) => YearInReview._internal(
    year: year,
    newParks: newParks,
    totals: VisitTotals.of(visits),
  );
}

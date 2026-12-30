import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

part 'visit_totals.freezed.dart';

/// Sums over some visits: how many, how long, what was collected and how
/// far the recorded hikes went.
@Freezed(copyWith: false)
abstract class VisitTotals with _$VisitTotals {
  const factory _internal({
    required int visits,
    required int parks,
    required int days,
    required int nights,
    required int stamps,
    required int magnets,
    required int hikes,
    required double distanceMeters,
    required double elevationGainMeters,
  }) = _VisitTotals;

  const new _();

  /// The totals of [visits]. A visit's nights are its days less one; a hike
  /// counts when it has stats from a GPX file.
  // ignore: prefer_constructors_over_static_methods (worked out from visits; a public constructor would let any numbers in)
  static VisitTotals of(List<Visit> visits) {
    var days = 0;
    var stamps = 0;
    var magnets = 0;
    var hikes = 0;
    var distance = 0.0;
    var gain = 0.0;
    for (final visit in visits) {
      days += visit.dates.dayCount;
      if (visit.souvenirs.passportStamp) stamps++;
      if (visit.souvenirs.magnet) magnets++;
      for (final activity in visit.activities) {
        if (activity.stats case Some(value: final stats)) {
          hikes++;
          distance += stats.distanceMeters;
          gain += stats.elevationGainMeters;
        }
      }
    }
    return VisitTotals._internal(
      visits: visits.length,
      parks: visits.map((v) => v.parkId).toSet().length,
      days: days,
      nights: days - visits.length,
      stamps: stamps,
      magnets: magnets,
      hikes: hikes,
      distanceMeters: distance,
      elevationGainMeters: gain,
    );
  }
}

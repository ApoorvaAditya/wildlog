import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_dates.freezed.dart';

/// The earliest and latest day that can be picked.
typedef DayLimits = ({CalendarDate first, CalendarDate last});

/// Always-valid days of a visit: [last] is never before [first]. A one-day
/// visit has the same [first] and [last].
@Freezed(copyWith: false)
abstract class VisitDates with _$VisitDates {
  const new _();

  const factory _internal({
    required CalendarDate first,
    required CalendarDate last,
  }) = _VisitDates;

  /// The longest time from arriving to leaving that can be picked.
  static const int maxDaysAway = 60;

  /// How many years back an arrival can be picked.
  static const int yearsBack = 100;

  /// A visit of one day.
  // ignore: prefer_constructors_over_static_methods (a public constructor with arguments would look like it skips validation; one day is always valid)
  static VisitDates singleDay(CalendarDate day) =>
      VisitDates._internal(first: day, last: day);

  /// Validates that [last] is not before [first].
  static Either<ValueFailure<String>, VisitDates> create({
    required CalendarDate first,
    required CalendarDate last,
  }) => last.isBefore(first)
      ? left(ValueFailure.belowMinimum(failedValue: last.iso, min: first.iso))
      : right(VisitDates._internal(first: first, last: last));

  /// How many days the visit spans, counting both ends.
  int get dayCount => first.daysUntil(last) + 1;

  /// This visit arriving on [day] instead, as long as before.
  VisitDates arrivingOn(CalendarDate day) => VisitDates._internal(
    first: day,
    last: day.addDays(first.daysUntil(last)),
  );

  /// This visit leaving on [day] instead; on [first] when [day] is earlier.
  VisitDates leavingOn(CalendarDate day) => VisitDates._internal(
    first: first,
    last: day.isBefore(first) ? first : day,
  );

  /// The days to arrive on: from 1 January [yearsBack] years ago to [today],
  /// because a visit is logged once it has begun. Widened to hold [first], so
  /// that a stored day is never moved by opening the picker.
  DayLimits arriveLimits(CalendarDate today) {
    final earliest = CalendarDate.of(
      DateTime.utc(today.utcMidnight.year - yearsBack),
    );
    return (
      first: first.isBefore(earliest) ? first : earliest,
      last: first.isAfter(today) ? first : today,
    );
  }

  /// The days to leave on: from [first] to [maxDaysAway] days later, or to
  /// [last] when a stored visit is longer.
  DayLimits get leaveLimits {
    final latest = first.addDays(maxDaysAway);
    return (first: first, last: last.isAfter(latest) ? last : latest);
  }
}

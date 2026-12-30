import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'visit_dates.freezed.dart';

/// Always-valid days of a visit: [last] is never before [first]. A one-day
/// visit has the same [first] and [last].
@Freezed(copyWith: false)
abstract class VisitDates with _$VisitDates {
  const new _();

  const factory _internal({
    required CalendarDate first,
    required CalendarDate last,
  }) = _VisitDates;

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
  int get dayCount => last.utcMidnight.difference(first.utcMidnight).inDays + 1;
}

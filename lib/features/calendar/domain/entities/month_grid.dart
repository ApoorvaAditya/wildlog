import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';

part 'month_grid.freezed.dart';

/// The days of one month, set out in weeks.
@Freezed(copyWith: false)
abstract class MonthGrid with _$MonthGrid {
  const factory _internal({
    required int leadingBlanks,
    required List<CalendarDate> days,
  }) = _MonthGrid;

  const new _();

  /// The grid of [month] of [year] for weeks that start on [firstWeekday],
  /// counted from Sunday as 0 (as `MaterialLocalizations` counts).
  // ignore: prefer_constructors_over_static_methods (worked out from the month; a public constructor would let any days in)
  static MonthGrid of({
    required int year,
    required Month month,
    required int firstWeekday,
  }) {
    final first = CalendarDate.of(DateTime(year, month.number));
    final length = first.daysUntil(first.addMonths(1));
    return MonthGrid._internal(
      // `DateTime.weekday` runs from Monday (1) to Sunday (7).
      leadingBlanks:
          (first.utcMidnight.weekday % DateTime.daysPerWeek - firstWeekday) %
          DateTime.daysPerWeek,
      days: [for (var i = 0; i < length; i++) first.addDays(i)],
    );
  }

  /// The cells week by week: `None` for the blanks before the first day and
  /// after the last.
  List<List<Option<CalendarDate>>> get weeks => [
    for (
      var start = -leadingBlanks;
      start < days.length;
      start += DateTime.daysPerWeek
    )
      [
        for (var i = start; i < start + DateTime.daysPerWeek; i++)
          Option.fromPredicate(
            i,
            (i) => i >= 0 && i < days.length,
          ).map((i) => days[i]),
      ],
  ];
}

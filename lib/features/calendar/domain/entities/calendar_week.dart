import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/calendar/domain/entities/month_grid.dart';
import 'package:wildlog/features/calendar/domain/entities/stay.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';

part 'calendar_week.freezed.dart';

/// The part of a [Stay] that falls in one week of a month: one bar.
@Freezed(copyWith: false)
abstract class BarSegment with _$BarSegment {
  /// A bar from [firstColumn] to [lastColumn], both counted from 0.
  const factory of({
    required Park park,
    required int firstColumn,
    required int lastColumn,

    /// Which row of bars it is in, counted from the top as 0.
    required int lane,

    /// Whether the stay began before this bar, in another week or month.
    required bool continuesBefore,

    /// Whether the stay goes on after this bar.
    required bool continuesAfter,
  }) = _BarSegment;

  const new _();

  /// Whether the bar is over [column].
  bool covers(int column) => column >= firstColumn && column <= lastColumn;
}

/// One week of a month with its bars.
@Freezed(copyWith: false)
abstract class CalendarWeek with _$CalendarWeek {
  const factory _internal({
    required List<Option<CalendarDate>> days,
    required List<BarSegment> segments,
  }) = _CalendarWeek;

  const new _();

  /// The weeks of [grid] with a bar for each of the [stays] that touch them.
  ///
  /// A bar keeps to one lane for the whole week, and takes the highest lane
  /// that is free. Bars that start earlier come first, then longer ones, then
  /// the order of [stays]. A bar ends where the week or the month does.
  static List<CalendarWeek> of(MonthGrid grid, List<Stay> stays) => [
    for (final days in grid.weeks) _week(days, stays),
  ];

  // ignore: prefer_constructors_over_static_methods (the days of a grid; a public constructor would let any in)
  static CalendarWeek _week(List<Option<CalendarDate>> days, List<Stay> stays) {
    final inMonth = [
      for (final (column, cell) in days.indexed)
        if (cell case Some(value: final day)) (column: column, day: day),
    ];
    // A week of a grid has at least one day of its month.
    final start = inMonth.first;
    final end = inMonth.last;
    final parts =
        [
          for (final (order, stay) in stays.indexed)
            if (!stay.first.isAfter(end.day) && !stay.last.isBefore(start.day))
              (
                order: order,
                stay: stay,
                first:
                    start.column +
                    math.max<int>(0, start.day.daysUntil(stay.first)),
                last:
                    end.column - math.max<int>(0, stay.last.daysUntil(end.day)),
              ),
        ]..sort((a, b) {
          if (a.first != b.first) return a.first - b.first;
          if (a.last != b.last) return b.last - a.last;
          return a.order - b.order;
        });

    // The last column taken in each lane.
    final taken = <int>[];
    final segments = <BarSegment>[];
    for (final part in parts) {
      final free = taken.indexWhere((last) => last < part.first);
      final lane = free < 0 ? taken.length : free;
      if (free < 0) {
        taken.add(part.last);
      } else {
        taken[free] = part.last;
      }
      segments.add(
        BarSegment.of(
          park: part.stay.park,
          firstColumn: part.first,
          lastColumn: part.last,
          lane: lane,
          continuesBefore: part.stay.first.isBefore(start.day),
          continuesAfter: part.stay.last.isAfter(end.day),
        ),
      );
    }
    return CalendarWeek._internal(days: days, segments: segments);
  }

  /// How many lanes the week needs to show every bar.
  int get lanes =>
      segments.fold(0, (most, bar) => math.max(most, bar.lane + 1));

  /// How many bars over [column] are left out when [shown] lanes are drawn.
  int hiddenAt(int column, {required int shown}) =>
      segments.where((bar) => bar.lane >= shown && bar.covers(column)).length;
}

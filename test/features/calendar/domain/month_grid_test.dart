import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/calendar/domain/entities/month_grid.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';

/// The day of the month in each cell, 0 for a blank.
List<List<int>> _numbers(MonthGrid grid) => [
  for (final week in grid.weeks)
    [
      for (final cell in week)
        cell.match(() => 0, (day) => day.utcMidnight.day),
    ],
];

MonthGrid _grid(int year, Month month, {int firstWeekday = 0}) =>
    MonthGrid.of(year: year, month: month, firstWeekday: firstWeekday);

void main() {
  // January 1, 2027 is a Friday.
  test('weeks can start on Sunday', () {
    final grid = _grid(2027, Month.january);

    expect(grid.leadingBlanks, 5);
    expect(_numbers(grid).first, [0, 0, 0, 0, 0, 1, 2]);
    expect(_numbers(grid).last, [31, 0, 0, 0, 0, 0, 0]);
  });

  test('weeks can start on Monday or Saturday', () {
    expect(_grid(2027, Month.january, firstWeekday: 1).leadingBlanks, 4);
    expect(_grid(2027, Month.january, firstWeekday: 6).leadingBlanks, 6);
  });

  test('a month that fits takes four weeks', () {
    final grid = _grid(2026, Month.february);

    expect(grid.weeks, hasLength(4));
    expect(
      grid.weeks.expand((week) => week),
      everyElement(isA<Some<Object>>()),
    );
  });

  test('a long month that starts late takes six weeks', () {
    expect(_grid(2026, Month.august).weeks, hasLength(6));
  });

  test('February has 29 days in a leap year', () {
    expect(_grid(2028, Month.february).days, hasLength(29));
    expect(_grid(2027, Month.february).days, hasLength(28));
  });

  test('every day of a year appears once, in weeks of seven', () {
    final days = [for (final month in Month.values) ..._grid(2027, month).days];

    expect(days, hasLength(365));
    for (var i = 1; i < days.length; i++) {
      expect(days[i - 1].daysUntil(days[i]), 1);
    }
    for (final month in Month.values) {
      expect(_grid(2027, month).weeks, everyElement(hasLength(7)));
    }
  });
}

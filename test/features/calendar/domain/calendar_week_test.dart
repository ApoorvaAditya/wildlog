import 'package:flutter_test/flutter_test.dart';
import 'package:wildlog/features/calendar/domain/entities/calendar_week.dart';
import 'package:wildlog/features/calendar/domain/entities/month_grid.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

import '../../parks/helpers.dart';
import '../../visits/helpers.dart';

final List<Park> _parks = [
  for (final id in ['a', 'b', 'c', 'd', 'e'])
    parkOf(id: 'park-$id', name: 'Park $id', npsCode: 'npk$id'),
  parkOf(id: 'long', name: 'Black Canyon of the Gunnison', npsCode: 'blca'),
];

Visit _visit(int id, String park, String first, [String? last]) =>
    visitOf(id: id, park: park, first: first, last: last);

/// The weeks of [month] of 2027 for [visits]. Sunday is 0.
List<CalendarWeek> _weeks(
  List<Visit> visits, {
  Month month = Month.march,
  int firstWeekday = 0,
}) => CalendarWeek.of(
  MonthGrid.of(year: 2027, month: month, firstWeekday: firstWeekday),
  VisitCalendar.of(
    catalog: catalogOf(_parks),
    visits: visits,
    today: dayOf('2027-01-01'),
  ).stays,
);

/// A bar as text: its park, columns and lane, with `<` or `>` on a side
/// where the stay goes on.
String _bar(BarSegment bar) =>
    '${bar.continuesBefore ? '<' : ''}${bar.park.id.value} '
    '${bar.firstColumn}-${bar.lastColumn}@${bar.lane}'
    '${bar.continuesAfter ? '>' : ''}';

List<List<String>> _bars(List<CalendarWeek> weeks) => [
  for (final week in weeks) [for (final bar in week.segments) _bar(bar)],
];

void main() {
  // March 1, 2027 is a Monday, so with weeks from Sunday it is column 1.
  test('a month without visits has weeks without bars', () {
    final weeks = _weeks(const []);

    expect(weeks, hasLength(5));
    expect(weeks.first.days, hasLength(7));
    expect(_bars(weeks), everyElement(isEmpty));
    expect(weeks.first.lanes, 0);
  });

  test('a visit of one day is a bar of one column', () {
    final weeks = _weeks([_visit(1, 'long', '2027-03-02')]);

    expect(_bars(weeks).first, ['long 2-2@0']);
    expect(weeks.first.segments.single.park.name.value, _parks.last.name.value);
    expect(weeks.first.lanes, 1);
  });

  test('a trip from Saturday to Sunday breaks into two weeks', () {
    final visits = [_visit(1, 'park-a', '2027-03-06', '2027-03-07')];

    expect(_bars(_weeks(visits)).take(2), [
      ['park-a 6-6@0>'],
      ['<park-a 0-0@0'],
    ]);
    // With weeks from Monday it stays in one piece.
    expect(_bars(_weeks(visits, firstWeekday: 1)).first, ['park-a 5-6@0']);
  });

  test('a long trip fills the weeks in between', () {
    final weeks = _weeks([_visit(1, 'park-a', '2027-03-05', '2027-03-16')]);

    expect(_bars(weeks).take(3), [
      ['park-a 5-6@0>'],
      ['<park-a 0-6@0>'],
      ['<park-a 0-2@0'],
    ]);
  });

  test('a trip over the end of a month goes on in the next', () {
    final visits = [_visit(1, 'park-a', '2027-03-30', '2027-04-02')];

    expect(_bars(_weeks(visits)).last, ['park-a 2-3@0>']);
    expect(_bars(_weeks(visits, month: Month.april)).first, ['<park-a 4-5@0']);
  });

  test('a trip from the year before or into the next goes on', () {
    final before = _weeks([
      _visit(1, 'park-a', '2026-12-30', '2027-01-02'),
    ], month: Month.january);
    final after = _weeks([
      _visit(1, 'park-a', '2027-12-30', '2028-01-02'),
    ], month: Month.december);

    expect(_bars(before).first, ['<park-a 5-6@0']);
    expect(_bars(after).last, ['park-a 4-5@0>']);
  });

  test('visits to one park that touch or overlap are one bar', () {
    for (final second in ['2027-03-03', '2027-03-04']) {
      final weeks = _weeks([
        _visit(2, 'park-a', second, '2027-03-05'),
        _visit(1, 'park-a', '2027-03-02', '2027-03-03'),
      ]);

      expect(_bars(weeks).first, ['park-a 2-5@0'], reason: second);
    }
  });

  test('a visit inside another adds nothing to it', () {
    final weeks = _weeks([
      _visit(1, 'park-a', '2027-03-01', '2027-03-05'),
      _visit(2, 'park-a', '2027-03-02'),
    ]);

    expect(_bars(weeks).first, ['park-a 1-5@0']);
  });

  test('a day apart makes two bars in the same lane', () {
    final weeks = _weeks([
      _visit(1, 'park-a', '2027-03-01'),
      _visit(2, 'park-a', '2027-03-03'),
    ]);

    expect(_bars(weeks).first, ['park-a 1-1@0', 'park-a 3-3@0']);
  });

  test('two parks on one day take two lanes, the longer on top', () {
    final weeks = _weeks([
      _visit(1, 'park-a', '2027-03-02'),
      _visit(2, 'park-b', '2027-03-02', '2027-03-04'),
    ]);

    expect(_bars(weeks).first, ['park-b 2-4@0', 'park-a 2-2@1']);
  });

  test('a bar keeps its lane for the week, and free lanes are reused', () {
    final weeks = _weeks([
      _visit(1, 'park-a', '2027-03-01', '2027-03-02'),
      _visit(2, 'park-b', '2027-03-02', '2027-03-05'),
      _visit(3, 'park-c', '2027-03-04', '2027-03-06'),
    ]);

    expect(_bars(weeks).first, [
      'park-a 1-2@0',
      'park-b 2-5@1',
      'park-c 4-6@0',
    ]);
    expect(weeks.first.lanes, 2);
  });

  test('parks with the same days are in catalog order', () {
    final weeks = _weeks([
      _visit(1, 'park-b', '2027-03-02'),
      _visit(2, 'park-a', '2027-03-02'),
    ]);

    expect(_bars(weeks).first, ['park-a 2-2@0', 'park-b 2-2@1']);
  });

  test('counts the bars past the lanes that are shown', () {
    final week = _weeks([
      _visit(1, 'park-a', '2027-03-02', '2027-03-04'),
      _visit(2, 'park-b', '2027-03-02', '2027-03-03'),
      _visit(3, 'park-c', '2027-03-02'),
      _visit(4, 'park-d', '2027-03-02', '2027-03-03'),
      _visit(5, 'park-e', '2027-03-02'),
    ]).first;

    expect(week.lanes, 5);
    expect(
      [for (var i = 0; i < 7; i++) week.hiddenAt(i, shown: 3)],
      [0, 0, 2, 0, 0, 0, 0],
    );
    expect(week.hiddenAt(3, shown: 1), 2);
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';

import '../../parks/helpers.dart';
import '../../visits/helpers.dart';

VisitCalendar _calendar(
  List<Visit> visits, {
  Option<int> chosen = const None(),
  String today = '2027-01-01',
}) => VisitCalendar.of(
  catalog: catalogOf(),
  visits: visits,
  today: dayOf(today),
  chosen: chosen,
);

/// The days of `calendar` with the ids of their parks, oldest first.
Map<String, List<String>> _days(VisitCalendar calendar) => {
  for (final day in calendar.days.keys.toList()..sort())
    day.iso: [for (final park in calendar.parksOn(day)) park.id.value],
};

void main() {
  test('without visits there is only the current year, empty', () {
    final calendar = _calendar(const []);

    expect(calendar.year, 2027);
    expect(calendar.years, [2027]);
    expect(calendar.parks, isEmpty);
    expect(calendar.days, isEmpty);
    expect(calendar.parksOn(dayOf('2027-01-01')), isEmpty);
  });

  test('offers the years with visits and the current one, oldest first', () {
    final calendar = _calendar([
      visitOf(first: '2024-05-03'),
      visitOf(id: 2, first: '2021-07-01'),
      visitOf(id: 3, first: '2024-08-09'),
    ]);

    expect(calendar.years, [2021, 2024, 2027]);
    expect(calendar.year, 2027);
  });

  test('shows the chosen year when it is offered', () {
    final calendar = _calendar([
      visitOf(first: '2024-05-03'),
    ], chosen: const Some(2024));

    expect(calendar.year, 2024);
    expect(_days(calendar), {
      '2024-05-03': ['zion'],
    });
  });

  test('falls back to the current year when the chosen one is gone', () {
    expect(_calendar(const [], chosen: const Some(2024)).year, 2027);
  });

  test('marks every day of a visit across months', () {
    final calendar = _calendar([
      visitOf(first: '2027-01-30', last: '2027-02-02'),
    ]);

    expect(_days(calendar).keys, [
      '2027-01-30',
      '2027-01-31',
      '2027-02-01',
      '2027-02-02',
    ]);
  });

  test('a visit across New Year shows in both years', () {
    final visits = [visitOf(first: '2025-12-30', last: '2026-01-02')];

    final old = _calendar(visits, chosen: const Some(2025));
    final next = _calendar(visits, chosen: const Some(2026));

    expect(old.years, [2025, 2026, 2027]);
    expect(_days(old).keys, ['2025-12-30', '2025-12-31']);
    expect(_days(next).keys, ['2026-01-01', '2026-01-02']);
  });

  test('a year in the middle of a very long visit is full', () {
    final calendar = _calendar([
      visitOf(first: '2024-12-31', last: '2026-01-01'),
    ], chosen: const Some(2025));

    expect(calendar.days, hasLength(365));
  });

  test('lists each park of a day once, in catalog order', () {
    final calendar = _calendar([
      visitOf(first: '2027-03-01', last: '2027-03-02'),
      visitOf(id: 2, park: 'yosemite', first: '2027-03-02'),
      visitOf(id: 3, first: '2027-03-02'),
    ]);

    expect(_days(calendar), {
      '2027-03-01': ['zion'],
      '2027-03-02': ['yosemite', 'zion'],
    });
    expect(
      [for (final park in calendar.parks) park.id.value],
      ['yosemite', 'zion'],
    );
  });

  test('lists whole stays that touch the year, by park then day', () {
    final calendar = _calendar([
      visitOf(first: '2027-03-01'),
      visitOf(id: 2, park: 'yosemite', first: '2027-05-01'),
      visitOf(id: 3, first: '2026-12-30', last: '2027-01-02'),
      visitOf(id: 4, first: '2025-07-01'),
    ]);

    expect(
      [
        for (final stay in calendar.stays)
          '${stay.park.id.value} ${stay.first.iso} ${stay.last.iso}',
      ],
      [
        'yosemite 2027-05-01 2027-05-01',
        'zion 2026-12-30 2027-01-02',
        'zion 2027-03-01 2027-03-01',
      ],
    );
  });

  test('starts the months at the first visit, through December', () {
    final calendar = _calendar([
      visitOf(first: '2027-05-10', last: '2027-05-12'),
      visitOf(id: 2, first: '2027-09-01'),
    ]);

    expect(calendar.months, Month.values.sublist(4));
  });

  test('a stay carried over from December shows all twelve months', () {
    final calendar = _calendar([
      visitOf(first: '2026-12-30', last: '2027-01-02'),
    ]);

    expect(calendar.months, Month.values);
  });

  test('without visits all twelve months show', () {
    expect(_calendar(const []).months, Month.values);
  });

  test('each year starts at its own first visit', () {
    final visits = [
      visitOf(first: '2026-05-03'),
      visitOf(id: 2, first: '2027-03-09'),
    ];

    expect(
      _calendar(visits, chosen: const Some(2026)).months,
      Month.values.sublist(4),
    );
    expect(_calendar(visits).months, Month.values.sublist(2));
  });

  test('leaves out parks of other countries, and their years', () {
    final calendar = _calendar([visitOf(park: 'banff', first: '2019-06-01')]);

    expect(calendar.years, [2027]);
    expect(calendar.days, isEmpty);
  });
}

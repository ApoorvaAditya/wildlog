import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/calendar/domain/entities/stay.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_dates.dart';

part 'visit_calendar.freezed.dart';

/// One year of a country's visits, day by day. Worked out from the visits,
/// never stored (ADR 21).
@Freezed(copyWith: false)
abstract class VisitCalendar with _$VisitCalendar {
  const factory _internal({
    required int year,
    required List<int> years,
    required List<Park> parks,
    required List<Stay> stays,
    required Map<CalendarDate, List<Park>> days,
  }) = _VisitCalendar;

  const new _();

  /// The calendar of [visits] to the parks of [catalog].
  ///
  /// [years] are every year a visit touches and the year of [today], oldest
  /// first. [year] is [chosen] when it is one of them, otherwise the year of
  /// [today]. [days] holds each day of [year] that was spent in a park, with
  /// every park once, in catalog order; [parks] are all of those parks.
  /// [stays] are the unbroken runs of days in one park that touch [year],
  /// whole, so they may begin before it or end after it; in catalog order,
  /// then oldest first. Visits to parks outside [catalog] are left out.
  // ignore: prefer_constructors_over_static_methods (worked out from visits; a public constructor would let any days in)
  static VisitCalendar of({
    required ParkCatalog catalog,
    required List<Visit> visits,
    required CalendarDate today,
    Option<int> chosen = const None(),
  }) {
    final known = {for (final park in catalog.parks.items) park.id};
    final here = [
      for (final visit in visits)
        if (known.contains(visit.parkId)) visit,
    ];
    final currentYear = today.utcMidnight.year;
    final years = <int>{
      currentYear,
      for (final visit in here)
        for (
          var y = visit.dates.first.utcMidnight.year;
          y <= visit.dates.last.utcMidnight.year;
          y++
        )
          y,
    }.toList()..sort();
    final year = chosen.filter(years.contains).getOrElse(() => currentYear);

    final newYear = CalendarDate.of(DateTime(year));
    final newYearsEve = CalendarDate.of(DateTime(year, 12, 31));
    final ids = <CalendarDate, Set<ParkId>>{};
    for (final visit in here) {
      final VisitDates(:first, :last) = visit.dates;
      final end = last.isAfter(newYearsEve) ? newYearsEve : last;
      for (
        var day = first.isBefore(newYear) ? newYear : first;
        !day.isAfter(end);
        day = day.addDays(1)
      ) {
        ids.putIfAbsent(day, () => {}).add(visit.parkId);
      }
    }
    final shown = {for (final parks in ids.values) ...parks};
    final stays = [
      for (final park in catalog.parks.items)
        if (shown.contains(park.id))
          for (final stay in _stays(park, here))
            if (!stay.first.isAfter(newYearsEve) &&
                !stay.last.isBefore(newYear))
              stay,
    ];
    return VisitCalendar._internal(
      year: year,
      years: years,
      parks: [
        for (final park in catalog.parks.items)
          if (shown.contains(park.id)) park,
      ],
      stays: stays,
      days: {
        for (final MapEntry(key: day, value: parkIds) in ids.entries)
          day: [
            for (final park in catalog.parks.items)
              if (parkIds.contains(park.id)) park,
          ],
      },
    );
  }

  /// The visits to [park], merged where they overlap or follow on.
  static List<Stay> _stays(Park park, List<Visit> visits) {
    final dates = [
      for (final visit in visits)
        if (visit.parkId == park.id) visit.dates,
    ]..sort((a, b) => a.first.compareTo(b.first));
    final stays = <Stay>[];
    for (final VisitDates(:first, :last) in dates) {
      if (stays.isNotEmpty && !first.isAfter(stays.last.last.addDays(1))) {
        final open = stays.removeLast();
        stays.add(
          Stay.of(
            park: park,
            first: open.first,
            last: last.isAfter(open.last) ? last : open.last,
          ),
        );
      } else {
        stays.add(Stay.of(park: park, first: first, last: last));
      }
    }
    return stays;
  }

  /// The months of [year] to show: from the month of the first day in
  /// [days] to December, or all twelve when [days] is empty.
  List<Month> get months {
    if (days.isEmpty) return Month.values;
    final first = days.keys
        .map((day) => day.utcMidnight.month)
        .reduce((a, b) => a < b ? a : b);
    return Month.values.sublist(first - 1);
  }

  /// The parks visited on [day]; empty when there were none.
  List<Park> parksOn(CalendarDate day) => days[day] ?? const [];
}

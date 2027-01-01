import 'dart:async';
import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_pop_up_button.dart';
import 'package:wildlog/design_system/adaptive_segmented_control.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/calendar/presentation/widgets/day_parks_sheet.dart';
import 'package:wildlog/features/calendar/presentation/widgets/month_card.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A year of visits, as a sliver: the years to choose from and the twelve
/// months, side by side where there is room.
class YearCalendar extends HookWidget {
  /// Shows the [visits] to the parks of [catalog].
  const new({
    required this.catalog,
    required this.visits,
    required this.today,
    required this.onParkSelected,
    super.key,
  });

  /// The parks of the chosen country.
  final ParkCatalog catalog;

  /// The user's visits.
  final List<Visit> visits;

  /// The day it is.
  final CalendarDate today;

  /// Called when the user opens a park from a day.
  final ValueChanged<Park> onParkSelected;

  /// The narrowest a month gets beside another, so its days can be tapped.
  static const double minMonthWidth = 344;

  /// The most months beside each other.
  static const int maxColumns = 4;

  /// The widest the calendar gets.
  static const double maxWidth = 1600;

  Future<void> _select(
    BuildContext context,
    CalendarDate day,
    List<Park> parks,
  ) async {
    if (parks case [final park]) return onParkSelected(park);
    final picked = await pickDayPark(context, day: day, parks: parks);
    if (!context.mounted) return;
    if (picked case Some(value: final park)) onParkSelected(park);
  }

  @override
  Widget build(BuildContext context) {
    final chosen = useState<Option<int>>(const None());
    final calendar = useMemoized(
      () => VisitCalendar.of(
        catalog: catalog,
        visits: visits,
        today: today,
        chosen: chosen.value,
      ),
      [catalog, visits, today, chosen.value],
    );
    final header = _Header(
      calendar: calendar,
      onYearSelected: (year) => chosen.value = Some(year),
    );
    final gap = context.spacing.sm;

    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final columns = math.max(
          1,
          math.min(
            maxColumns,
            (constraints.crossAxisExtent + gap) ~/ (minMonthWidth + gap),
          ),
        );
        return SliverList.builder(
          itemCount: 1 + (Month.values.length / columns).ceil(),
          itemBuilder: (context, index) {
            if (index == 0) return header;
            final first = (index - 1) * columns;
            return Padding(
              padding: EdgeInsets.only(bottom: gap),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: gap,
                children: [
                  for (var i = first; i < first + columns; i++)
                    Expanded(
                      child: i < Month.values.length
                          ? MonthCard(
                              calendar: calendar,
                              month: Month.values[i],
                              today: today,
                              onDaySelected: (day, parks) =>
                                  unawaited(_select(context, day, parks)),
                              onParkSelected: onParkSelected,
                            )
                          : const SizedBox.shrink(),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const new({required this.calendar, required this.onYearSelected});

  final VisitCalendar calendar;
  final ValueChanged<int> onYearSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final material = MaterialLocalizations.of(context);
    String nameOf(int year) => material.formatYear(DateTime(year));
    final years = calendar.years;
    return Padding(
      padding: EdgeInsets.only(
        top: context.spacing.lg,
        bottom: context.spacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          // One year is nothing to choose from: the months name it. A few
          // share the width; more go in a menu.
          if (years.length > _YearSlot.values.length)
            Center(
              child: AdaptivePopUpButton<int>(
                options: [
                  for (final year in years)
                    (value: year, label: nameOf(year), locale: null),
                ],
                selected: calendar.year,
                semanticLabel: l10n.calendarYearLabel,
                onChanged: onYearSelected,
              ),
            )
          else if (years.length > 1)
            AdaptiveSegmentedControl<_YearSlot>(
              values: _YearSlot.values.sublist(0, years.length),
              selected: _YearSlot.values[years.indexOf(calendar.year)],
              labelOf: (slot) => nameOf(years[slot.index]),
              semanticLabel: l10n.calendarYearLabel,
              onChanged: (slot) => onYearSelected(years[slot.index]),
            ),
          if (calendar.parks.isEmpty)
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.calendarNoVisits(nameOf(calendar.year)),
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// The places in the row of years, for the segmented control, which chooses
/// among the values of an enum.
enum _YearSlot { first, second, third, fourth }

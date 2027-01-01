import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/calendar/domain/entities/month_grid.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/park_colors.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Called with a day that was spent in parks, and those parks.
typedef DaySelected = void Function(CalendarDate day, List<Park> parks);

/// The grid of one month: a bar in each park's colour on the days spent in
/// it.
class MonthCard extends StatelessWidget {
  /// Shows [month] of the year of [calendar].
  const new({
    required this.calendar,
    required this.month,
    required this.today,
    required this.onDaySelected,
    super.key,
  });

  /// The year's days.
  final VisitCalendar calendar;

  /// The month to show.
  final Month month;

  /// The day it is, which is outlined.
  final CalendarDate today;

  /// Called when the user taps a day with a visit.
  final DaySelected onDaySelected;

  /// The most bars a day shows; further parks are counted.
  static const int maxBars = 5;

  static const double _barHeight = 4;
  static const double _barGap = 1;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final grid = MonthGrid.of(
      year: calendar.year,
      month: month,
      firstWeekday: MaterialLocalizations.of(context).firstDayOfWeekIndex,
    );
    final title = l10n.calendarMonth(DateTime(calendar.year, month.number));
    int busiest(Iterable<CalendarDate> days) => days.fold(
      0,
      (most, day) => math.max(most, calendar.parksOn(day).length),
    );
    final scaler = MediaQuery.textScalerOf(context);
    final numberHeight =
        scaler.scale(context.textTheme.bodySmall?.fontSize ?? 12) * 1.5;
    // Every day of a week is as tall as its busiest one needs.
    double heightOf(List<Option<CalendarDate>> week) {
      final most = busiest([
        for (final cell in week)
          if (cell case Some(value: final day)) day,
      ]);
      return math.max(
        kMinInteractiveDimension,
        numberHeight +
            math.min(most, maxBars) * (_barHeight + _barGap) +
            (most > maxBars ? numberHeight : 0) +
            context.spacing.xs,
      );
    }

    final isEmpty = busiest(grid.days) == 0;
    final labelStyle = context.textTheme.labelSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    return Material(
      color: context.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: context.colorScheme.outlineVariant),
      ),
      child: Padding(
        // Little at the sides, so that seven days of 48 fit on a phone.
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.xs / 2,
          vertical: context.spacing.xs,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsets.all(context.spacing.xs),
              child: Semantics(
                header: true,
                label: isEmpty ? l10n.calendarMonthEmpty(title) : title,
                excludeSemantics: true,
                child: Text(title, style: context.textTheme.titleMedium),
              ),
            ),
            // The second week is always whole, so it names all seven days.
            // Screen readers hear the weekday with each day's date.
            ExcludeSemantics(
              child: Row(
                children: [
                  for (final Option<CalendarDate> cell in grid.weeks[1])
                    if (cell case Some(value: final day))
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            l10n.calendarWeekday(day.local),
                            style: labelStyle,
                          ),
                        ),
                      ),
                ],
              ),
            ),
            for (final week in grid.weeks)
              Row(
                children: [
                  for (final cell in week)
                    Expanded(
                      child: SizedBox(
                        height: heightOf(week),
                        child: switch (cell) {
                          Some(value: final day) => _Day(
                            day: day,
                            parks: calendar.parksOn(day),
                            isToday: day == today,
                            numberHeight: numberHeight,
                            onSelected: onDaySelected,
                          ),
                          None() => null,
                        },
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Day extends StatelessWidget {
  const new({
    required this.day,
    required this.parks,
    required this.isToday,
    required this.numberHeight,
    required this.onSelected,
  });

  final CalendarDate day;
  final List<Park> parks;
  final bool isToday;
  final double numberHeight;
  final DaySelected onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final radius = BorderRadius.circular(8);
    final number = MaterialLocalizations.of(context)
        .formatDecimal(day.utcMidnight.day);

    final content = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        border: isToday ? Border.all(color: colors.onSurface, width: 2) : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.xs / 2,
          vertical: context.spacing.xs / 2,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: numberHeight,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  number,
                  style: context.textTheme.bodySmall?.copyWith(
                    color: parks.isEmpty
                        ? colors.onSurfaceVariant
                        : colors.onSurface,
                    fontWeight: parks.isEmpty && !isToday
                        ? FontWeight.w400
                        : FontWeight.w800,
                  ),
                ),
              ),
            ),
            for (final park in parks.take(MonthCard.maxBars))
              Container(
                height: MonthCard._barHeight,
                margin: const EdgeInsets.only(bottom: MonthCard._barGap),
                decoration: BoxDecoration(
                  color: ParkColors.of(park.id.value, colors.brightness),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            if (parks.length > MonthCard.maxBars)
              SizedBox(
                height: numberHeight,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    l10n.calendarMoreParks(parks.length - MonthCard.maxBars),
                    style: context.textTheme.labelSmall,
                  ),
                ),
              ),
          ],
        ),
      ),
    );

    // Empty days say nothing to a screen reader, except today.
    if (parks.isEmpty && !isToday) return ExcludeSemantics(child: content);

    final date = l10n.calendarDate(day.local);
    final described = parks.isEmpty
        ? date
        : l10n.calendarDayVisits(
            date,
            parks.map((park) => park.name.value).join(', '),
          );
    final label = isToday ? l10n.calendarToday(described) : described;

    if (parks.isEmpty) {
      return Semantics(
        container: true,
        label: label,
        excludeSemantics: true,
        child: content,
      );
    }
    void select() => onSelected(day, parks);
    return Semantics(
      container: true,
      button: true,
      label: label,
      onTap: select,
      excludeSemantics: true,
      child: InkWell(borderRadius: radius, onTap: select, child: content),
    );
  }
}

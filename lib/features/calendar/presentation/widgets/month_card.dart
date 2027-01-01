import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/calendar/domain/entities/calendar_week.dart';
import 'package:wildlog/features/calendar/domain/entities/month_grid.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/calendar/presentation/widgets/week_row.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The grid of one month, with a named bar across the days of each stay.
class MonthCard extends StatelessWidget {
  /// Shows [month] of the year of [calendar].
  const new({
    required this.calendar,
    required this.month,
    required this.today,
    required this.onDaySelected,
    required this.onParkSelected,
    super.key,
  });

  /// The year's days.
  final VisitCalendar calendar;

  /// The month to show.
  final Month month;

  /// The day it is, which is marked.
  final CalendarDate today;

  /// Called when the user taps a day with a visit.
  final DaySelected onDaySelected;

  /// Called when the user taps a bar.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final grid = MonthGrid.of(
      year: calendar.year,
      month: month,
      firstWeekday: MaterialLocalizations.of(context).firstDayOfWeekIndex,
    );
    final title = l10n.calendarMonth(DateTime(calendar.year, month.number));
    final isEmpty = grid.days.every((day) => calendar.parksOn(day).isEmpty);
    final labelStyle = context.textTheme.labelSmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    // Little at the sides, so that a day is as wide as it can be to tap.
    final side = context.spacing.xs / 2;

    return Material(
      color: context.colorScheme.surfaceContainerLow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: context.colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: side,
          vertical: context.spacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(
                // In line with what is in the other cards.
                start: context.spacing.md - side,
                end: context.spacing.md - side,
                bottom: context.spacing.sm,
              ),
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
              child: Padding(
                padding: EdgeInsets.only(bottom: context.spacing.xs),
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
            ),
            for (final week in CalendarWeek.of(grid, calendar.stays))
              WeekRow(
                week: week,
                calendar: calendar,
                today: today,
                onDaySelected: onDaySelected,
                onParkSelected: onParkSelected,
              ),
          ],
        ),
      ),
    );
  }
}

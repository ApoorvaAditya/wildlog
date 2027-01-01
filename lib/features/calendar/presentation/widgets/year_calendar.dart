import 'dart:async';
import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/calendar/presentation/widgets/day_parks_sheet.dart';
import 'package:wildlog/features/calendar/presentation/widgets/month_card.dart';
import 'package:wildlog/features/calendar/presentation/widgets/park_swatch.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/month.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A year of visits: the years to choose from, which colour is which park,
/// and the twelve months, side by side where there is room.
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

    return ConstrainedContent(
      maxWidth: maxWidth,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final columns = math.max(
            1,
            math.min(
              maxColumns,
              (constraints.maxWidth - gap) ~/ (minMonthWidth + gap),
            ),
          );
          return ListView.builder(
            // Narrow sides leave a 360 wide phone days of 48.
            padding: EdgeInsets.fromLTRB(
              context.spacing.xs,
              gap,
              context.spacing.xs,
              context.spacing.lg,
            ),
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
                              )
                            : const SizedBox.shrink(),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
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
    final gap = context.spacing.sm;
    return Padding(
      padding: EdgeInsets.fromLTRB(gap, 0, gap, context.spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: [
          Wrap(
            spacing: gap,
            runSpacing: gap,
            children: [
              for (final year in calendar.years)
                ChoiceChip(
                  label: Text(material.formatYear(DateTime(year))),
                  selected: year == calendar.year,
                  onSelected: (_) => onYearSelected(year),
                ),
            ],
          ),
          if (calendar.parks.isEmpty)
            Semantics(
              liveRegion: true,
              child: Text(
                l10n.calendarNoVisits(
                  material.formatYear(DateTime(calendar.year)),
                ),
                style: context.textTheme.bodyLarge?.copyWith(
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ),
            )
          else
            Semantics(
              container: true,
              explicitChildNodes: true,
              label: l10n.calendarLegendLabel,
              child: Wrap(
                spacing: context.spacing.md,
                runSpacing: context.spacing.xs,
                children: [
                  for (final park in calendar.parks)
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: context.spacing.xs,
                      children: [
                        ParkSwatch(park),
                        Flexible(child: ParkNameText(park)),
                      ],
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

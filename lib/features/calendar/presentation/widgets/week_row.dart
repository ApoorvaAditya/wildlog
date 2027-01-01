import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/calendar/domain/entities/calendar_week.dart';
import 'package:wildlog/features/calendar/domain/entities/visit_calendar.dart';
import 'package:wildlog/features/calendar/presentation/widgets/bar_lines.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/park_colors.dart';
import 'package:wildlog/theme/theme_context.dart';

/// Called with a day that was spent in parks, and those parks.
typedef DaySelected = void Function(CalendarDate day, List<Park> parks);

/// One week of a month: the days, and over them a bar for each stay with the
/// park's name in it.
class WeekRow extends StatelessWidget {
  /// Shows [week], whose parks are those of [calendar].
  const new({
    required this.week,
    required this.calendar,
    required this.today,
    required this.onDaySelected,
    required this.onParkSelected,
    super.key,
  });

  /// The days and bars.
  final CalendarWeek week;

  /// The year's days.
  final VisitCalendar calendar;

  /// The day it is, which is marked.
  final CalendarDate today;

  /// Called when the user taps a day with a visit.
  final DaySelected onDaySelected;

  /// Called when the user taps a bar.
  final ValueChanged<Park> onParkSelected;

  /// The most bars above each other; further parks are counted.
  static const int maxLanes = 3;

  static const double _laneGap = 2;
  static const double _endGap = 1.5;
  static const double _textInset = 3;
  static const double _textPadding = 1.5;
  static const Radius _corner = Radius.circular(5);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final column = constraints.maxWidth / DateTime.daysPerWeek;
      final scaler = MediaQuery.textScalerOf(context);
      final textStyle = DefaultTextStyle.of(context).style.merge(
        context.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          height: 1.2,
        ),
      );
      final painter = TextPainter(
        textDirection: TextDirection.ltr,
        textScaler: scaler,
        locale: ParkNameText.dataLocale,
      );
      Size measure(String text) {
        painter
          ..text = TextSpan(text: text, style: textStyle)
          ..layout();
        return painter.size;
      }

      final lineHeight = measure('Ag').height;
      final bars = [
        for (final bar in week.segments)
          if (bar.lane < maxLanes) _layOut(bar, column, measure),
      ];
      painter.dispose();

      // A lane is as tall as its tallest bar.
      final laneHeights = [
        for (var lane = 0; lane < math.min(week.lanes, maxLanes); lane++)
          bars
                      .where((laid) => laid.bar.lane == lane)
                      .fold(
                        1,
                        (most, laid) => math.max(most, laid.lines.length),
                      ) *
                  lineHeight +
              _textPadding * 2,
      ];
      final numberHeight =
          scaler.scale(context.textTheme.bodySmall?.fontSize ?? 12) * 1.7;
      final hidden = [
        for (var i = 0; i < DateTime.daysPerWeek; i++)
          week.hiddenAt(i, shown: maxLanes),
      ];
      double top(int lane) => laneHeights
          .take(lane)
          .fold(numberHeight, (sum, height) => sum + height + _laneGap);
      final height = math.max(
        kMinInteractiveDimension,
        top(laneHeights.length) +
            (hidden.any((count) => count > 0) ? numberHeight : 0) +
            context.spacing.xs / 2,
      );

      return DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: context.colorScheme.outlineVariant,
              width: 0.5,
            ),
          ),
        ),
        child: SizedBox(
          height: height,
          child: Stack(
            children: [
              Positioned.fill(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    for (final (i, cell) in week.days.indexed)
                      Expanded(
                        child: switch (cell) {
                          Some(value: final day) => _Day(
                            day: day,
                            parks: calendar.parksOn(day),
                            isToday: day == today,
                            numberHeight: numberHeight,
                            hidden: hidden[i],
                            onSelected: onDaySelected,
                          ),
                          None() => const SizedBox.shrink(),
                        },
                      ),
                  ],
                ),
              ),
              for (final (:bar, :lines, :fits) in bars)
                _positioned(
                  context,
                  bar: bar,
                  column: column,
                  top: top(bar.lane),
                  height: laneHeights[bar.lane],
                  child: _label(context, bar, lines, fits, textStyle),
                ),
            ],
          ),
        ),
      );
    },
  );

  ({BarSegment bar, List<String> lines, bool fits}) _layOut(
    BarSegment bar,
    double column,
    Size Function(String text) measure,
  ) {
    final room =
        (bar.lastColumn - bar.firstColumn + 1) * column -
        (bar.continuesBefore ? 0 : _endGap) -
        (bar.continuesAfter ? 0 : _endGap) -
        _textInset * 2;
    final lines = barLines(
      bar.park.name.value,
      width: room,
      measure: (text) => measure(text).width,
    );
    return (
      bar: bar,
      lines: lines,
      fits: lines.every((line) => measure(line).width <= room),
    );
  }

  /// The bar's place. A side where the stay goes on is flat and reaches the
  /// end of its day.
  Widget _positioned(
    BuildContext context, {
    required BarSegment bar,
    required double column,
    required double top,
    required double height,
    required Widget child,
  }) {
    final brightness = context.colorScheme.brightness;
    final before = bar.continuesBefore ? 0.0 : _endGap;
    final after = bar.continuesAfter ? 0.0 : _endGap;
    return PositionedDirectional(
      key: ValueKey((bar.park.id, bar.firstColumn)),
      start: bar.firstColumn * column + before,
      width: (bar.lastColumn - bar.firstColumn + 1) * column - before - after,
      top: top,
      height: height,
      // Each day names its parks for screen readers, and opens them.
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onParkSelected(bar.park),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: ParkColors.of(bar.park.id.value, brightness),
              borderRadius: BorderRadiusDirectional.horizontal(
                start: bar.continuesBefore ? Radius.zero : _corner,
                end: bar.continuesAfter ? Radius.zero : _corner,
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: _textInset),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  /// The name, from the start of the bar. A line with no room for it fades
  /// out at its end: park names are English, so on the right.
  Widget _label(
    BuildContext context,
    BarSegment bar,
    List<String> lines,
    bool fits,
    TextStyle style,
  ) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final line in lines)
        Text(
          line,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.fade,
          locale: ParkNameText.dataLocale,
          textDirection: TextDirection.ltr,
          textAlign: fits && Directionality.of(context) == TextDirection.rtl
              ? TextAlign.right
              : TextAlign.left,
          style: style.copyWith(
            color: ParkColors.inkOn(context.colorScheme.brightness),
          ),
        ),
    ],
  );
}

class _Day extends StatelessWidget {
  const new({
    required this.day,
    required this.parks,
    required this.isToday,
    required this.numberHeight,
    required this.hidden,
    required this.onSelected,
  });

  final CalendarDate day;
  final List<Park> parks;
  final bool isToday;
  final double numberHeight;

  /// How many of the day's bars are not drawn.
  final int hidden;
  final DaySelected onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final number = MaterialLocalizations.of(context)
        .formatDecimal(day.utcMidnight.day);

    Widget line(String text, Color color, {FontWeight? weight}) => FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        style: context.textTheme.bodySmall?.copyWith(
          color: color,
          fontWeight: weight,
        ),
      ),
    );

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(
          height: numberHeight,
          // Today's number sits on a filled disc, as on Apple's calendar.
          child: Center(
            child: Container(
              width: numberHeight,
              height: numberHeight,
              alignment: Alignment.center,
              decoration: isToday
                  ? BoxDecoration(color: colors.primary, shape: BoxShape.circle)
                  : null,
              child: line(
                number,
                isToday ? colors.onPrimary : colors.onSurface,
                weight: isToday ? FontWeight.w700 : null,
              ),
            ),
          ),
        ),
        if (hidden > 0)
          SizedBox(
            height: numberHeight,
            child: line(
              l10n.calendarMoreParks(hidden),
              colors.onSurfaceVariant,
            ),
          ),
      ],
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
      child: InkWell(onTap: select, child: content),
    );
  }
}

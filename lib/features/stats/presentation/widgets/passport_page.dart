import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/even_grid.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/passport_ink.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The totals as a page of a park passport: the days in the postmark, and
/// visits, nights, stamps and magnets as ink stamps around it. The recorded
/// hikes are a quiet line below. The page is light paper in either theme.
///
/// At large text or on a narrow page the stamps give way to plain figures.
class PassportPage extends HookWidget {
  /// Shows [totals], since the year [since] of the first visit.
  const new({
    required this.totals,
    required this.since,
    required this.units,
    super.key,
  });

  /// What is counted.
  final VisitTotals totals;

  /// The year of the first visit, if there is one.
  final Option<int> since;

  /// How distances read.
  final DistanceUnits units;

  /// From this share of the normal text size, there are no stamps.
  static const double _plainScale = 1.3;

  /// The narrowest page the stamps fit on.
  static const double _stampsWidth = 260;

  /// The widest the stamps spread on a large screen.
  static const double _maxWidth = 480;

  /// The corner radius of the page.
  static const double _radius = 16;

  @override
  Widget build(BuildContext context) {
    final outer = Theme.of(context);
    final highContrast = MediaQuery.highContrastOf(context);
    final theme = useMemoized(
      () => AppTheme.ticket(outer, highContrast: highContrast),
      [outer.brightness, outer.platform, outer.visualDensity, highContrast],
    );
    final corners = BorderRadius.circular(_radius);
    return Theme(
      data: theme,
      child: Builder(
        builder: (context) => DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: corners,
            // On the light ground the paper needs a line round it.
            border: switch (outer.brightness) {
              Brightness.light => Border.all(color: outer.colorScheme.outline),
              Brightness.dark => null,
            },
          ),
          child: ClipRRect(
            borderRadius: corners,
            child: ColoredBox(
              color: context.colorScheme.surface,
              child: CustomPaint(
                painter: ContourPainter(color: context.colorScheme.onSurface),
                child: Padding(
                  padding: EdgeInsets.all(context.spacing.md - 4),
                  child: _content(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    final l10n = context.l10n;
    final isLarge =
        MediaQuery.textScalerOf(context).scale(10) > 10 * _plainScale;
    return Column(
      spacing: context.spacing.sm,
      children: [
        LayoutBuilder(
          builder: (context, constraints) =>
              isLarge || constraints.maxWidth < _stampsWidth
              ? _Plain(page: this)
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: _maxWidth),
                    child: _Stamps(
                      page: this,
                      width: math.min(constraints.maxWidth, _maxWidth),
                    ),
                  ),
                ),
        ),
        if (totals.hikes > 0)
          DefaultTextStyle.merge(
            style: context.textTheme.bodySmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: context.spacing.md,
              children: [
                for (final line in _hikeLines(l10n))
                  Semantics(container: true, child: Text(line)),
              ],
            ),
          ),
      ],
    );
  }

  /// The recorded hikes, how far they went and how high.
  List<String> _hikeLines(AppLocalizations l10n) {
    final distance = units.distance(totals.distanceMeters);
    final climb = units.climb(totals.elevationGainMeters);
    final hikes = l10n.statsNumber(totals.hikes);
    return [
      '$hikes ${l10n.statsHikesLabel(totals.hikes)}',
      '${l10n.statsDistanceNumber(distance)} ${units.distanceLabel(l10n)}',
      '${l10n.statsNumber(climb)} ${units.climbLabel(l10n)}',
    ];
  }

  /// What screen readers say for the days.
  String _daysSentence(AppLocalizations l10n) => since.match(
    () =>
        '${l10n.statsNumber(totals.days)} '
        '${l10n.statsDaysLabel(totals.days)}',
    (year) => l10n.statsPassportDaysSince(totals.days, year),
  );
}

/// One figure: what is seen is excluded, and screen readers get `sentence`,
/// in the order of `order`.
Widget _figure({
  required String sentence,
  required double order,
  required Widget child,
}) => Semantics(
  container: true,
  sortKey: OrdinalSortKey(order),
  label: sentence,
  excludeSemantics: true,
  child: child,
);

/// The number and the word under it, shrunk to the room there is.
class _Lettering extends StatelessWidget {
  const new({
    required this.number,
    required this.word,
    required this.ink,
    required this.numberSize,
    required this.wordSize,
  });

  final String number;
  final String word;
  final Color ink;
  final double numberSize;
  final double wordSize;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 3,
      children: [
        Text(
          number,
          style: context.textTheme.headlineMedium?.copyWith(
            color: ink,
            fontSize: numberSize,
            height: 1,
            // Figures stand as tall as the capitals below them.
            fontFeatures: const [FontFeature.liningFigures()],
          ),
        ),
        Text(
          word.toUpperCase(),
          style: (context.textTheme.labelMedium ?? const TextStyle()).copyWith(
            color: ink,
            fontSize: wordSize,
            fontWeight: FontWeight.w700,
            fontVariations: const [FontVariation('wght', 700)],
            letterSpacing: 1,
          ),
        ),
      ],
    ),
  );
}

/// The four ink stamps: number, word and sentence of each.
List<({int count, String word, String sentence})> _counts(
  AppLocalizations l10n,
  VisitTotals totals,
) {
  ({int count, String word, String sentence}) of(
    int count,
    String word,
    String label,
  ) =>
      (count: count, word: word, sentence: '${l10n.statsNumber(count)} $label');
  return [
    of(
      totals.visits,
      l10n.statsVisitsLabel(totals.visits),
      l10n.statsVisitsLabel(totals.visits),
    ),
    of(
      totals.nights,
      l10n.statsNightsLabel(totals.nights),
      l10n.statsNightsLabel(totals.nights),
    ),
    of(
      totals.stamps,
      l10n.statsPassportStamps(totals.stamps),
      l10n.statsStampsLabel(totals.stamps),
    ),
    of(
      totals.magnets,
      l10n.statsMagnetsLabel(totals.magnets),
      l10n.statsMagnetsLabel(totals.magnets),
    ),
  ];
}

class _Stamps extends StatelessWidget {
  const new({required this.page, required this.width});

  final PassportPage page;
  final double width;

  /// The share of the page's width the postmark takes.
  static const double _postmarkShare = 0.46;

  /// How askew each stamp was put down, in degrees.
  static const List<double> _tilts = [-5, 5, 4, -4];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final postmark = math.min(PostmarkPainter.size, width * _postmarkShare);
    final scale = postmark / PostmarkPainter.size;
    final counts = _counts(l10n, page.totals);
    Widget stamp(int index, Color ink, {required bool isOval}) => _figure(
      sentence: counts[index].sentence,
      order: index + 1,
      child: Transform.rotate(
        angle: _tilts[index] * math.pi / 180,
        child: CustomPaint(
          painter: CancelPainter(ink: ink, isOval: isOval),
          child: SizedBox(
            height: 74,
            width: double.infinity,
            child: Padding(
              padding: EdgeInsets.all(context.spacing.sm),
              child: _Lettering(
                number: l10n.statsNumber(counts[index].count),
                word: counts[index].word,
                ink: ink,
                numberSize: 29,
                wordSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
    Widget side(Widget top, Widget bottom) =>
        Expanded(child: Column(spacing: 14, children: [top, bottom]));

    return CustomPaint(
      foregroundPainter: DryInkPainter(paper: colors.surface),
      child: Row(
        spacing: context.spacing.sm,
        children: [
          side(
            stamp(0, colors.secondary, isOval: false),
            stamp(2, colors.onSurface, isOval: true),
          ),
          _figure(
            sentence: page._daysSentence(l10n),
            order: 0,
            child: SizedBox.square(
              dimension: postmark,
              child: CustomPaint(
                painter: PostmarkPainter(
                  top: l10n.statsPassportTitle.toUpperCase(),
                  bottom: page.since.map(
                    (year) => l10n.statsPassportSince(year).toUpperCase(),
                  ),
                  style: (context.textTheme.labelMedium ?? const TextStyle())
                      .copyWith(
                        color: colors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        fontVariations: const [FontVariation('wght', 700)],
                        letterSpacing: 0,
                      ),
                  ink: colors.primary,
                ),
                child: Padding(
                  // Inside the inner ring.
                  padding: EdgeInsets.all(34 * scale),
                  child: _Lettering(
                    number: l10n.statsNumber(page.totals.days),
                    word: l10n.statsPassportDays(page.totals.days),
                    ink: colors.primary,
                    numberSize: 54 * scale,
                    wordSize: 14 * scale,
                  ),
                ),
              ),
            ),
          ),
          side(
            stamp(1, colors.secondary, isOval: false),
            stamp(3, colors.onSurface, isOval: true),
          ),
        ],
      ),
    );
  }
}

/// The same page without ink frames, for large text.
class _Plain extends StatelessWidget {
  const new({required this.page});

  final PassportPage page;

  /// Narrowest a figure gets at the normal text size.
  static const double _cellWidth = 72;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colorScheme;
    final heading = context.textTheme.titleSmall?.copyWith(
      color: colors.primary,
    );
    return Column(
      spacing: context.spacing.sm,
      children: [
        _figure(
          sentence: page._daysSentence(l10n),
          order: 0,
          child: Column(
            children: [
              Text(
                l10n.statsPassportTitle,
                textAlign: TextAlign.center,
                style: heading,
              ),
              _Lettering(
                number: l10n.statsNumber(page.totals.days),
                word: l10n.statsPassportDays(page.totals.days),
                ink: colors.primary,
                numberSize: 54,
                wordSize: 14,
              ),
              if (page.since case Some(value: final year))
                Text(
                  l10n.statsPassportSince(year),
                  textAlign: TextAlign.center,
                  style: heading,
                ),
            ],
          ),
        ),
        EvenGrid(
          minCellWidth: _cellWidth,
          children: [
            for (final (index, count) in _counts(l10n, page.totals).indexed)
              _figure(
                sentence: count.sentence,
                order: index + 1,
                child: _Lettering(
                  number: l10n.statsNumber(count.count),
                  word: count.word,
                  ink: colors.onSurface,
                  numberSize: 29,
                  wordSize: 11,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

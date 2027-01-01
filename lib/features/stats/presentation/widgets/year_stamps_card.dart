import 'dart:math' as math;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_card.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_stamp_painter.dart';
import 'package:wildlog/features/stats/domain/entities/year_in_review.dart';
import 'package:wildlog/features/stats/presentation/widgets/park_photo_stamp.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// One year: its counts and its new parks as photo stamps. A year with more
/// than [previewCount] new parks shows that many and a tile that opens all
/// of them, with their names. A year with up to [previewCount] shows them all,
/// with names, and has no tile. Who took the photos is said wherever all are
/// shown (ADR 29).
class YearStampsCard extends HookWidget {
  /// Shows [year] and reports a pressed park to [onParkSelected].
  const new({required this.year, required this.onParkSelected, super.key});

  /// The year shown.
  final YearInReview year;

  /// Called with the park whose stamp is pressed.
  final ValueChanged<Park> onParkSelected;

  /// How many stamps a year shows beside the tile.
  static const int previewCount = 4;

  /// From this share of the normal text size, the tile is a row of its own.
  static const double _rowScale = 1.3;

  /// The least a tile is across, and a stamp beside it.
  static const double _target = 48;

  /// Narrowest a named stamp gets at the normal text size.
  static const double _namedSide = 72;

  /// The widest a stamp gets.
  static const double _maxSide = 140;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final outer = Theme.of(context);
    final highContrast = MediaQuery.highContrastOf(context);
    final inks = useMemoized(
      () => AppTheme.ticket(outer, highContrast: highContrast).colorScheme,
      [outer.brightness, outer.platform, outer.visualDensity, highContrast],
    );
    final isOpen = useState(false);
    // Or the list would fold an opened year that is scrolled away.
    useAutomaticKeepAlive(wantKeepAlive: isOpen.value);
    final parks = year.newParks;
    final hasTile = parks.length > previewCount;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          _Header(year: year),
          if (parks.isNotEmpty)
            LayoutBuilder(
              builder: (context, constraints) => hasTile && !isOpen.value
                  ? _preview(
                      context,
                      constraints.maxWidth,
                      inks,
                      onOpen: () => isOpen.value = true,
                    )
                  : _all(context, constraints.maxWidth, inks),
            ),
          if (parks.isNotEmpty && (!hasTile || isOpen.value))
            ..._credits(context),
          if (hasTile && isOpen.value)
            Center(
              child: _Link(
                label: l10n.statsYearHide,
                onTap: () => isOpen.value = false,
              ),
            ),
        ],
      ),
    );
  }

  /// A side that fits `columns` of them in `width`.
  double _sideOf(double width, int columns, double gap) => math.min(
    ((width - (columns - 1) * gap) / columns).floorToDouble(),
    _maxSide,
  );

  Widget _preview(
    BuildContext context,
    double width,
    ColorScheme inks, {
    required VoidCallback onOpen,
  }) {
    final l10n = context.l10n;
    final gap = context.spacing.sm;
    final more = year.newParks.length - previewCount;
    final isRow = MediaQuery.textScalerOf(context).scale(10) > 10 * _rowScale;
    const allInLine = previewCount + 1;
    // One line when the five are large enough to press, otherwise two.
    final columns = isRow
        ? previewCount
        : width >= allInLine * _target + previewCount * gap
        ? allInLine
        : 3;
    final side = _sideOf(width, columns, gap);
    final stamps = [
      for (final park in year.newParks.take(previewCount))
        ParkPhotoStamp(
          key: ValueKey(park.id),
          park: park,
          side: side,
          inks: inks,
          onTap: () => onParkSelected(park),
        ),
    ];
    final tile = _MoreTile(
      semanticsLabel: l10n.statsYearSeeAllLabel(
        year.newParks.length,
        year.year,
      ),
      onTap: onOpen,
      children: [
        Text(
          l10n.statsYearMore(more),
          style: context.textTheme.titleLarge?.copyWith(
            fontFamily: AppTheme.slabFont,
            fontWeight: FontWeight.w700,
            fontFeatures: const [FontFeature.liningFigures()],
          ),
        ),
        Text(
          l10n.statsYearSeeAll,
          textAlign: TextAlign.center,
          style: context.textTheme.titleSmall?.copyWith(
            color: context.colorScheme.primary,
          ),
        ),
      ],
    );
    if (isRow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: [
          Wrap(spacing: gap, runSpacing: gap, children: stamps),
          tile,
        ],
      );
    }
    return Wrap(
      spacing: gap,
      runSpacing: gap,
      children: [
        ...stamps,
        SizedBox.square(dimension: side, child: tile),
      ],
    );
  }

  /// Every new park, with its name.
  Widget _all(BuildContext context, double width, ColorScheme inks) {
    final gap = context.spacing.sm;
    final least = MediaQuery.textScalerOf(context).scale(_namedSide);
    final columns = math.max(1, ((width + gap) / (least + gap)).floor());
    final side = _sideOf(width, columns, gap);
    return Wrap(
      spacing: gap,
      runSpacing: context.spacing.md,
      children: [
        for (final park in year.newParks)
          ParkPhotoStamp(
            key: ValueKey(park.id),
            park: park,
            side: side,
            inks: inks,
            hasName: true,
            onTap: () => onParkSelected(park),
          ),
      ],
    );
  }

  /// Who took the photos, once each; nothing when there are none.
  List<Widget> _credits(BuildContext context) {
    final credits = {
      for (final park in year.newParks)
        if (park.photo case Some(value: final photo)) photo.credit,
    };
    return [
      if (credits.isNotEmpty)
        Text(
          context.l10n.statsPhotoCredits(credits.join('; ')),
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
    ];
  }
}

/// The year, and what was done in it.
class _Header extends StatelessWidget {
  const new({required this.year});

  final YearInReview year;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totals = year.totals;
    final newParks = year.newParks.length;
    final number = context.textTheme.titleLarge?.copyWith(
      fontFamily: AppTheme.slabFont,
      fontWeight: FontWeight.w700,
      color: context.colorScheme.onSurface,
      fontFeatures: const [FontFeature.liningFigures()],
    );
    final word = context.textTheme.bodySmall?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: context.spacing.sm,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.statsYearHeading(year.year),
            style: context.textTheme.headlineMedium?.copyWith(
              fontFeatures: const [FontFeature.liningFigures()],
            ),
          ),
        ),
        Wrap(
          spacing: context.spacing.sm + context.spacing.xs,
          children: [
            for (final (count, label) in [
              (newParks, l10n.statsYearNewParksLabel(newParks)),
              (totals.visits, l10n.statsVisitsLabel(totals.visits)),
              (totals.nights, l10n.statsNightsLabel(totals.nights)),
            ])
              Semantics(
                container: true,
                label: '${l10n.statsNumber(count)} $label',
                excludeSemantics: true,
                child: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(text: l10n.statsNumber(count), style: number),
                      TextSpan(text: ' $label', style: word),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

/// The dashed place after the stamps that opens the year. It is filled with
/// the ground, on which the action colour reads.
class _MoreTile extends StatelessWidget {
  const new({
    required this.semanticsLabel,
    required this.onTap,
    required this.children,
  });

  final String semanticsLabel;
  final VoidCallback onTap;
  final List<Widget> children;

  static const double _radius = 8;

  @override
  Widget build(BuildContext context) {
    final corners = BorderRadius.circular(_radius);
    return MergeSemantics(
      child: Semantics(
        button: true,
        expanded: false,
        label: semanticsLabel,
        child: Material(
          color: context.colorScheme.surface,
          borderRadius: corners,
          child: InkWell(
            onTap: onTap,
            splashFactory: NoSplash.splashFactory,
            borderRadius: corners,
            child: CustomPaint(
              painter: DashedPlacePainter(
                color: context.colorScheme.onSurfaceVariant,
                radius: _radius,
              ),
              child: ExcludeSemantics(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: YearStampsCard._target,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(context.spacing.xs),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Column(children: children),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// What folds an opened year again.
class _Link extends StatelessWidget {
  const new({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final corners = BorderRadius.circular(8);
    final ink = context.colorScheme.primary;
    return MergeSemantics(
      child: Semantics(
        button: true,
        expanded: true,
        child: Material(
          color: context.colorScheme.surface,
          borderRadius: corners,
          child: InkWell(
            onTap: onTap,
            splashFactory: NoSplash.splashFactory,
            borderRadius: corners,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: context.spacing.xs,
                  children: [
                    Flexible(
                      child: Text(
                        label,
                        style: context.textTheme.titleSmall?.copyWith(
                          color: ink,
                        ),
                      ),
                    ),
                    Icon(AppIcons.fold.of(context), size: 20, color: ink),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

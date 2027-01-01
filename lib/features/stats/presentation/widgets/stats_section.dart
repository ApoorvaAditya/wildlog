import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/app_card.dart';
import 'package:wildlog/design_system/even_grid.dart';
import 'package:wildlog/design_system/section_heading.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/stats/domain/entities/park_stats.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/domain/entities/year_in_review.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_badge.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's stats for [overview]'s country: totals, milestones and each
/// year. Laid out in a column, for a screen that scrolls. Expects a
/// [VisitsBloc] above it.
class StatsSection extends StatelessWidget {
  /// Creates the section.
  const new({required this.overview, super.key});

  /// The parks and statuses the stats are about.
  final ParkOverview overview;

  @override
  Widget build(BuildContext context) => switch (context
      .watch<VisitsBloc>()
      .state) {
    VisitsLoaded(:final visits) => _Stats(overview: overview, visits: visits),
    VisitsError(:final failure) => _VisitsError(
      message: failure.message(context.l10n),
    ),
    VisitsInitial() || VisitsLoading() => Padding(
      padding: EdgeInsets.all(context.spacing.lg),
      child: const ParksLoadingView(),
    ),
  };
}

class _VisitsError extends StatelessWidget {
  const new({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.all(context.spacing.md),
    child: Semantics(
      liveRegion: true,
      child: Text(
        message,
        textAlign: TextAlign.center,
        style: context.textTheme.bodyLarge,
      ),
    ),
  );
}

class _Stats extends HookWidget {
  const new({required this.overview, required this.visits});

  final ParkOverview overview;
  final List<Visit> visits;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final stats = useMemoized(() => ParkStats.of(overview, visits), [
      overview,
      visits,
    ]);
    final units = DistanceUnits.of(
      Localizations.localeOf(context),
      overview.catalog.country.code,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Totals(totals: stats.totals, units: units),
        SectionHeading(l10n.statsMilestonesSection),
        EvenGrid(
          minCellWidth: MilestoneBadge.size,
          children: [
            for (final milestone in stats.milestones)
              MilestoneBadge(milestone: milestone),
          ],
        ),
        SectionHeading(l10n.statsYearsSection),
        if (stats.years.isEmpty)
          Text(
            l10n.statsNoVisits,
            textAlign: TextAlign.center,
            style: context.textTheme.bodyLarge?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
            ),
          ),
        for (final (index, year) in stats.years.indexed) ...[
          if (index > 0) SizedBox(height: context.spacing.sm),
          _Year(year: year),
        ],
      ],
    );
  }
}

class _Totals extends StatelessWidget {
  const new({required this.totals, required this.units});

  final VisitTotals totals;
  final DistanceUnits units;

  /// Narrowest a card gets, so three fit on a phone's row.
  static const double _cardWidth = 96;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cells = [
      (l10n.statsNumber(totals.visits), l10n.statsVisitsLabel(totals.visits)),
      (l10n.statsNumber(totals.days), l10n.statsDaysLabel(totals.days)),
      (l10n.statsNumber(totals.nights), l10n.statsNightsLabel(totals.nights)),
      (l10n.statsNumber(totals.stamps), l10n.statsStampsLabel(totals.stamps)),
      (
        l10n.statsNumber(totals.magnets),
        l10n.statsMagnetsLabel(totals.magnets),
      ),
      if (totals.hikes > 0) ...[
        (l10n.statsNumber(totals.hikes), l10n.statsHikesLabel(totals.hikes)),
        (
          l10n.statsDistanceNumber(units.distance(totals.distanceMeters)),
          units.distanceLabel(l10n),
        ),
        (
          l10n.statsNumber(units.climb(totals.elevationGainMeters)),
          units.climbLabel(l10n),
        ),
      ],
    ];
    return EvenGrid(
      minCellWidth: _cardWidth,
      children: [
        for (final (number, label) in cells)
          AppCard(
            child: _Figure(number: number, label: label),
          ),
      ],
    );
  }
}

/// A number with what it counts below it, in the middle of its cell.
class _Figure extends StatelessWidget {
  const new({required this.number, required this.label});

  final String number;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    container: true,
    label: '$number $label',
    excludeSemantics: true,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          number,
          textAlign: TextAlign.center,
          style: context.textTheme.headlineSmall,
        ),
        Text(
          label,
          textAlign: TextAlign.center,
          style: context.textTheme.bodySmall?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    ),
  );
}

class _Year extends StatelessWidget {
  const new({required this.year});

  final YearInReview year;

  /// Narrowest a number's cell gets, so the three fit on a phone's card.
  static const double _figureWidth = 72;

  /// Narrowest a park's name gets, so two fit on a phone's card.
  static const double _parkWidth = 128;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final totals = year.totals;
    final newParks = year.newParks.length;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: context.spacing.sm,
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.statsYearHeading(year.year),
              textAlign: TextAlign.center,
              style: context.textTheme.titleMedium,
            ),
          ),
          EvenGrid(
            minCellWidth: _figureWidth,
            children: [
              _Figure(
                number: l10n.statsNumber(newParks),
                label: l10n.statsYearNewParksLabel(newParks),
              ),
              _Figure(
                number: l10n.statsNumber(totals.visits),
                label: l10n.statsVisitsLabel(totals.visits),
              ),
              _Figure(
                number: l10n.statsNumber(totals.nights),
                label: l10n.statsNightsLabel(totals.nights),
              ),
            ],
          ),
          if (year.newParks.isNotEmpty) ...[
            const Divider(height: 1),
            DefaultTextStyle.merge(
              textAlign: TextAlign.center,
              child: EvenGrid(
                minCellWidth: _parkWidth,
                children: [
                  for (final park in year.newParks) ParkNameText(park),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

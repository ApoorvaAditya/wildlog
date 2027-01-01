import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/even_grid.dart';
import 'package:wildlog/design_system/section_heading.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/stats/domain/entities/park_stats.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_badge.dart';
import 'package:wildlog/features/stats/presentation/widgets/passport_page.dart';
import 'package:wildlog/features/stats/presentation/widgets/year_stamps_card.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The user's stats for [overview]'s country: totals as a passport page,
/// milestones and each year with its new parks as photo stamps. Laid out in
/// a column, for a screen that scrolls. Expects a [VisitsBloc] above it.
class StatsSection extends StatelessWidget {
  /// Creates the section.
  const new({required this.overview, required this.onParkSelected, super.key});

  /// The parks and statuses the stats are about.
  final ParkOverview overview;

  /// Called with the park whose photo stamp is pressed.
  final ValueChanged<Park> onParkSelected;

  @override
  Widget build(BuildContext context) =>
      switch (context.watch<VisitsBloc>().state) {
        VisitsLoaded(:final visits) => _Stats(
          overview: overview,
          visits: visits,
          onParkSelected: onParkSelected,
        ),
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
  const new({
    required this.overview,
    required this.visits,
    required this.onParkSelected,
  });

  final ParkOverview overview;
  final List<Visit> visits;
  final ValueChanged<Park> onParkSelected;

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
        PassportPage(
          totals: stats.totals,
          // The years are newest first.
          since: stats.years.isEmpty
              ? const None()
              : Some(stats.years.last.year),
          units: units,
        ),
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
          YearStampsCard(
            // An opened year stays open when a newer one arrives above it.
            key: ValueKey(year.year),
            year: year,
            onParkSelected: onParkSelected,
          ),
        ],
      ],
    );
  }
}

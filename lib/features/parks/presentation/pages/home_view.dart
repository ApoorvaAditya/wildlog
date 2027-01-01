import 'package:app_responsive/app_responsive.dart';
import 'package:app_share/app_share.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/main_scaffold.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_counts.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/stats/presentation/widgets/stats_section.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The map tab: the user's counts, the parks on the country's map (or in a
/// list when there is no map) and their stats. Expects a [ParksBloc] and a
/// [VisitsBloc] above it.
class HomeView extends StatelessWidget {
  /// Creates the screen, sharing the map through [share].
  const new({required this.share, super.key});

  /// Opens the share sheet for the map picture.
  final ShareService share;

  @override
  Widget build(BuildContext context) => MainScaffold(
    tab: MainTab.map,
    body: BlocBuilder<ParksBloc, ParksState>(
      builder: (context, state) => switch (state) {
        ParksInitial() || ParksLoading() => const ParksLoadingView(),
        ParksLoaded(:final overview) => _Home(overview: overview, share: share),
        ParksError(:final failure) => ParksErrorView(failure: failure),
      },
    ),
  );
}

class _Home extends HookWidget {
  const new({required this.overview, required this.share});

  final ParkOverview overview;
  final ShareService share;

  @override
  Widget build(BuildContext context) {
    final country = overview.catalog.country;
    final mapLayout = useMemoized(
      () =>
          CountryMap.of(country).map((map) => ParkMapLayout.of(overview, map)),
      [overview],
    );
    void open(Park park) =>
        ParkRoute(parkId: park.id.value).push<void>(context);

    return ConstrainedContent(
      child: ListView(
        padding: EdgeInsets.only(bottom: context.spacing.lg),
        children: [
          ParkCounts(overview: overview),
          switch (mapLayout) {
            Some(value: final mapLayout) => Padding(
              padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
              child: ParkMap(layout: mapLayout, onParkSelected: open),
            ),
            // A country without a flat map has the list in its place.
            None() => ParkList(overview: overview, onParkSelected: open),
          },
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: context.spacing.md,
              top: context.spacing.lg,
            ),
            child: Semantics(
              header: true,
              child: Text(
                context.l10n.statsSection,
                style: context.textTheme.headlineSmall,
              ),
            ),
          ),
          StatsSection(overview: overview, share: share),
        ],
      ),
    );
  }
}

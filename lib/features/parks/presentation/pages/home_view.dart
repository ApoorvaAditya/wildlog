import 'dart:math' as math;

import 'package:app_core/app_core.dart';
import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_pop_up_button.dart';
import 'package:wildlog/design_system/adaptive_segmented_control.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_counts.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/settings/presentation/routes/settings_route.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The ways the home screen shows parks.
enum HomeLayout {
  /// On a globe.
  globe,

  /// On the country's flat map.
  map,

  /// As a list.
  list,
}

/// Home screen: the user's counts, then the parks on a map or in a list.
/// Expects a [ParksBloc] above it.
class HomeView extends StatelessWidget {
  /// Creates the home screen.
  const new({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(context.l10n.appTitle),
      actions: [
        AdaptiveIconButton(
          icon: AppIcons.stats,
          label: context.l10n.statsOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const StatsRoute().push<void>(context),
        ),
        AdaptiveIconButton(
          icon: AppIcons.settings,
          label: context.l10n.settingsOpenTooltip,
          emphasis: ButtonEmphasis.subtle,
          onPressed: () => const SettingsRoute().push<void>(context),
        ),
      ],
    ),
    body: ParksSaveFailureListener(
      child: BlocBuilder<ParksBloc, ParksState>(
        builder: (context, state) => switch (state) {
          ParksInitial() || ParksLoading() => const ParksLoadingView(),
          ParksLoaded(:final countries, :final overview) => _Home(
            countries: countries,
            overview: overview,
          ),
          ParksError(:final failure) => ParksErrorView(failure: failure),
        },
      ),
    ),
  );
}

class _Home extends HookWidget {
  const new({required this.countries, required this.overview});

  /// Tallest the globe gets, so the page still shows what is around it.
  static const double _globeHeight = 520;

  final NonEmptyList<Country> countries;
  final ParkOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final layout = useState(HomeLayout.globe);
    final country = overview.catalog.country;
    final mapLayout = useMemoized(
      () =>
          CountryMap.of(country).map((map) => ParkMapLayout.of(overview, map)),
      [overview],
    );
    // A country without a flat map shows the globe in place of the map.
    final shown = layout.value == HomeLayout.map && mapLayout.isNone()
        ? HomeLayout.globe
        : layout.value;
    void open(Park park) =>
        ParkRoute(parkId: park.id.value).push<void>(context);

    return SafeArea(
      child: ConstrainedContent(
        child: ListView(
          padding: EdgeInsets.only(bottom: context.spacing.lg),
          children: [
            if (countries.length > 1)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.spacing.md),
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AdaptivePopUpButton<Country>(
                    options: [
                      for (final option in countries.items)
                        (
                          value: option,
                          label: option.name,
                          locale: ParkNameText.dataLocale,
                        ),
                    ],
                    selected: country,
                    semanticLabel: l10n.homeCountryLabel,
                    onChanged: (chosen) => context.read<ParksBloc>().add(
                      ParksEvent.countryChosen(chosen),
                    ),
                  ),
                ),
              ),
            ParkCounts(overview: overview),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.spacing.md,
                vertical: context.spacing.sm,
              ),
              child: AdaptiveSegmentedControl<HomeLayout>(
                // A country without a flat map has the globe and the list.
                values: [
                  for (final value in HomeLayout.values)
                    if (value != HomeLayout.map || mapLayout.isSome()) value,
                ],
                selected: shown,
                labelOf: (value) => switch (value) {
                  HomeLayout.globe => l10n.homeViewGlobe,
                  HomeLayout.map => l10n.homeViewMap,
                  HomeLayout.list => l10n.homeViewList,
                },
                semanticLabel: l10n.homeViewSemanticLabel,
                onChanged: (value) => layout.value = value,
              ),
            ),
            // A country without a flat map is shown as a list.
            switch ((shown, mapLayout)) {
              (HomeLayout.globe, _) => Padding(
                padding: EdgeInsets.all(context.spacing.md),
                child: LayoutBuilder(
                  builder: (context, constraints) => SizedBox(
                    height: math.min(constraints.maxWidth, _globeHeight),
                    child: ParkGlobe(overview: overview, onParkSelected: open),
                  ),
                ),
              ),
              (HomeLayout.map, Some(value: final mapLayout)) => Padding(
                padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
                child: ParkMap(layout: mapLayout, onParkSelected: open),
              ),
              (HomeLayout.list, _) ||
              (_, None()) => ParkList(overview: overview, onParkSelected: open),
            },
          ],
        ),
      ),
    );
  }
}

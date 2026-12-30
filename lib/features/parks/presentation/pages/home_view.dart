import 'package:app_responsive/app_responsive.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_segmented_control.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_counts.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/settings/presentation/routes/settings_route.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The two ways the home screen shows parks.
enum HomeLayout {
  /// On the US map.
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
          ParksLoaded(:final overview) => _Home(overview: overview),
          ParksError(:final failure) => ParksErrorView(failure: failure),
        },
      ),
    ),
  );
}

class _Home extends HookWidget {
  const new({required this.overview});

  final ParkOverview overview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final layout = useState(HomeLayout.map);
    final mapLayout = useMemoized(() => ParkMapLayout.of(overview), [overview]);
    void open(Park park) =>
        ParkRoute(parkId: park.id.value).push<void>(context);

    return SafeArea(
      child: ConstrainedContent(
        child: ListView(
          padding: EdgeInsets.only(bottom: context.spacing.lg),
          children: [
            ParkCounts(overview: overview),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: context.spacing.md,
                vertical: context.spacing.sm,
              ),
              child: AdaptiveSegmentedControl<HomeLayout>(
                values: HomeLayout.values,
                selected: layout.value,
                labelOf: (value) => switch (value) {
                  HomeLayout.map => l10n.homeViewMap,
                  HomeLayout.list => l10n.homeViewList,
                },
                semanticLabel: l10n.homeViewSemanticLabel,
                onChanged: (value) => layout.value = value,
              ),
            ),
            switch (layout.value) {
              HomeLayout.map => Padding(
                padding: EdgeInsets.symmetric(vertical: context.spacing.sm),
                child: ParkMap(layout: mapLayout, onParkSelected: open),
              ),
              HomeLayout.list => ParkList(
                overview: overview,
                onParkSelected: open,
              ),
            },
          ],
        ),
      ),
    );
  }
}

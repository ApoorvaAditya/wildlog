import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_pop_up_button.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/field_tab_bar.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/settings/presentation/routes/settings_route.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The main screens, in the order of the tab bar.
enum MainTab {
  /// The map, the counts and the stats.
  map,

  /// The parks, in the user's order.
  ranking,

  /// The days of the user's visits.
  calendar,
}

/// The frame of the main screens: the country and the app's name on top,
/// the settings button beside them, [body] in between and the tab bar with
/// the add button at the foot. Expects a [ParksBloc] above it.
class MainScaffold extends StatelessWidget {
  /// Frames [body] as the screen of [tab].
  const new({required this.tab, required this.body, super.key});

  /// The screen that is showing.
  final MainTab tab;

  /// The screen's content.
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final parks = context.watch<ParksBloc>().state;
    return ContourBackdrop(
      child: Scaffold(
        body: Column(
          children: [
            _Header(state: parks),
            Expanded(child: ParksSaveFailureListener(child: body)),
          ],
        ),
        bottomNavigationBar: FieldTabBar(
          tabs: [
            (icon: AppIcons.map, label: l10n.tabMap),
            (icon: AppIcons.ranking, label: l10n.tabRanking),
            (icon: AppIcons.calendar, label: l10n.tabCalendar),
          ],
          selectedIndex: tab.index,
          onSelected: (index) => switch (MainTab.values[index]) {
            MainTab.map => const HomeRoute().go(context),
            MainTab.ranking => const RankingRoute().go(context),
            MainTab.calendar => const CalendarRoute().go(context),
          },
          addLabel: l10n.visitAddButton,
          onAdd: switch (parks) {
            ParksLoaded(:final overview) => () => unawaited(
              _addVisit(context, overview.catalog),
            ),
            ParksInitial() || ParksLoading() || ParksError() => null,
          },
        ),
      ),
    );
  }
}

/// Asks which park, then opens the form for a new visit to it.
Future<void> _addVisit(BuildContext context, ParkCatalog catalog) async {
  final park = await pickPark(context, catalog);
  if (!context.mounted) return;
  if (park case Some(value: final park)) {
    await NewVisitRoute(parkId: park.id.value).push<void>(context);
  }
}

class _Header extends StatelessWidget {
  const new({required this.state});

  final ParksState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(
          context.spacing.md,
          context.spacing.xs,
          context.spacing.sm,
          context.spacing.xs,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (state case ParksLoaded(:final countries, :final overview))
                    AdaptivePopUpButton(
                      options: [
                        for (final option in countries.items)
                          (
                            value: option,
                            label: option.name,
                            locale: ParkNameText.dataLocale,
                          ),
                      ],
                      selected: overview.catalog.country,
                      semanticLabel: l10n.homeCountryLabel,
                      onChanged: (chosen) => context.read<ParksBloc>().add(
                        ParksEvent.countryChosen(chosen),
                      ),
                    ),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.appTitle,
                      style: context.textTheme.headlineLarge?.copyWith(
                        fontFamily: AppTheme.slabFont,
                        fontWeight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            AdaptiveIconButton(
              icon: AppIcons.settings,
              label: l10n.settingsOpenTooltip,
              emphasis: ButtonEmphasis.subtle,
              onPressed: () => const SettingsRoute().push<void>(context),
            ),
          ],
        ),
      ),
    );
  }
}

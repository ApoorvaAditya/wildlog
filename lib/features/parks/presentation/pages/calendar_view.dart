import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/features/calendar/presentation/widgets/year_calendar.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/main_scaffold.dart';
import 'package:wildlog/features/parks/presentation/widgets/parks_status_views.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/l10n/visit_failure_message.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The calendar tab: the days spent in the country's parks, a year at a
/// time. Expects a [ParksBloc] and a [VisitsBloc] above it.
class CalendarView extends StatelessWidget {
  /// Creates the screen, reading today's date from [clock].
  const new({required this.clock, super.key});

  /// Says what day it is.
  final Clock clock;

  @override
  Widget build(BuildContext context) => MainScaffold(
    tab: MainTab.calendar,
    maxWidth: YearCalendar.maxWidth,
    slivers: [
      BlocBuilder<ParksBloc, ParksState>(
        builder: (context, state) => switch (state) {
          ParksInitial() || ParksLoading() => const SliverFillRemaining(
            hasScrollBody: false,
            child: ParksLoadingView(),
          ),
          ParksLoaded(:final overview) => _Visits(
            catalog: overview.catalog,
            today: CalendarDate.of(clock.now()),
          ),
          ParksError(:final failure) => SliverFillRemaining(
            hasScrollBody: false,
            child: ParksErrorView(failure: failure),
          ),
        },
      ),
    ],
  );
}

class _Visits extends StatelessWidget {
  const new({required this.catalog, required this.today});

  final ParkCatalog catalog;
  final CalendarDate today;

  @override
  Widget build(BuildContext context) =>
      switch (context.watch<VisitsBloc>().state) {
        VisitsLoaded(:final visits) => YearCalendar(
          catalog: catalog,
          visits: visits,
          today: today,
          onParkSelected: (park) =>
              ParkRoute(parkId: park.id.value).push<void>(context),
        ),
        VisitsError(:final failure) => SliverFillRemaining(
          hasScrollBody: false,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: context.spacing.md,
            children: [
              Semantics(
                liveRegion: true,
                child: Text(
                  failure.message(context.l10n),
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge,
                ),
              ),
              AdaptiveButton(
                label: context.l10n.retryButtonLabel,
                onPressed: () =>
                    context.read<VisitsBloc>().add(const VisitsEvent.started()),
              ),
            ],
          ),
        ),
        VisitsInitial() || VisitsLoading() => const SliverFillRemaining(
          hasScrollBody: false,
          child: ParksLoadingView(),
        ),
      };
}

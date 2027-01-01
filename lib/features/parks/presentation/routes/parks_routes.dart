import 'package:app_core/app_core.dart';
import 'package:app_share/app_share.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/tab_page.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/parks/presentation/pages/calendar_view.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/pages/parks_shell.dart';
import 'package:wildlog/features/parks/presentation/pages/ranking_view.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_page.dart';

part 'parks_routes.g.dart';

/// Shell around the parks screens: holds the one [ParksShell] bloc they
/// share. The generated `$parksShellRoute` is registered in
/// `app/app_router.dart`.
@TypedShellRoute<ParksShellRoute>(
  routes: [
    TypedGoRoute<HomeRoute>(
      path: '/',
      routes: [
        TypedGoRoute<ParkRoute>(
          path: 'parks/:parkId',
          routes: [
            TypedGoRoute<NewVisitRoute>(path: 'visits/new'),
            TypedGoRoute<EditVisitRoute>(path: 'visits/:visitId'),
          ],
        ),
      ],
    ),
    TypedGoRoute<RankingRoute>(path: '/ranking'),
    TypedGoRoute<CalendarRoute>(path: '/calendar'),
  ],
)
class ParksShellRoute extends ShellRouteData {
  /// Creates the route.
  const new();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) =>
      ParksShell(child: navigator);
}

/// The home screen, the first tab: the map of parks with the user's counts
/// and stats.
class HomeRoute extends GoRouteData with $HomeRoute {
  /// Creates the route.
  const new();

  // Switching tabs swaps the screen in place (ADR 27).
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => TabPage(
    key: state.pageKey,
    child: HomeView(share: getIt<ShareService>()),
  );
}

/// The second tab: the parks in the user's order.
class RankingRoute extends GoRouteData with $RankingRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      TabPage(key: state.pageKey, child: const RankingView());
}

/// The third tab: the days of the user's visits.
class CalendarRoute extends GoRouteData with $CalendarRoute {
  /// Creates the route.
  const new();

  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) => TabPage(
    key: state.pageKey,
    child: CalendarView(clock: getIt<Clock>()),
  );
}

/// One park's page.
class ParkRoute extends GoRouteData with $ParkRoute {
  /// Creates the route to the park with id [parkId].
  const new({required this.parkId});

  /// The park's id as it appears in the location. Validated by the page.
  final String parkId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      ParkView(parkId: parkId);
}

/// The form for a new visit to a park.
class NewVisitRoute extends GoRouteData with $NewVisitRoute {
  /// Creates the route for a new visit to the park with id [parkId].
  const new({required this.parkId});

  /// The park's id as it appears in the location. Validated by the page.
  final String parkId;

  // Something new to fill in comes up over the screen and has a cross, as on
  // iOS. Other pages come in the way the platform's own do.
  @override
  Page<void> buildPage(BuildContext context, GoRouterState state) =>
      MaterialPage(
        key: state.pageKey,
        fullscreenDialog: true,
        child: VisitFormPage(parkId: parkId),
      );
}

/// The form that changes a visit.
class EditVisitRoute extends GoRouteData with $EditVisitRoute {
  /// Creates the route to the visit with id [visitId] of park [parkId].
  const new({required this.parkId, required this.visitId});

  /// The park's id as it appears in the location. Validated by the page.
  final String parkId;

  /// The visit's id as it appears in the location. Validated by the page.
  final String visitId;

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      VisitFormPage(parkId: parkId, visitId: visitId);
}

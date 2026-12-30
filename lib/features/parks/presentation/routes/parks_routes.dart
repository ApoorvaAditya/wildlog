import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/pages/parks_shell.dart';

part 'parks_routes.g.dart';

/// Shell around the parks screens: holds the one [ParksShell] bloc they
/// share. The generated `$parksShellRoute` is registered in
/// `app/app_router.dart`.
@TypedShellRoute<ParksShellRoute>(
  routes: [
    TypedGoRoute<HomeRoute>(
      path: '/',
      routes: [TypedGoRoute<ParkRoute>(path: 'parks/:parkId')],
    ),
  ],
)
class ParksShellRoute extends ShellRouteData {
  /// Creates the route.
  const new();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) =>
      ParksShell(child: navigator);
}

/// The home screen: the map of parks with the user's counts.
class HomeRoute extends GoRouteData with $HomeRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeView();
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

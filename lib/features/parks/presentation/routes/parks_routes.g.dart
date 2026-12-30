// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'parks_routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$parksShellRoute];

RouteBase get $parksShellRoute => ShellRouteData.$route(
  factory: $ParksShellRouteExtension._fromState,
  routes: [
    GoRouteData.$route(
      path: '/',
      hasOverriddenOnExit: false,
      factory: $HomeRoute._fromState,
      routes: [
        GoRouteData.$route(
          path: 'parks/:parkId',
          hasOverriddenOnExit: false,
          factory: $ParkRoute._fromState,
        ),
      ],
    ),
  ],
);

extension $ParksShellRouteExtension on ParksShellRoute {
  static ParksShellRoute _fromState(GoRouterState state) =>
      const ParksShellRoute();
}

mixin $HomeRoute on GoRouteData {
  static HomeRoute _fromState(GoRouterState state) => const HomeRoute();

  @override
  String get location => GoRouteData.$location('/');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

mixin $ParkRoute on GoRouteData {
  static ParkRoute _fromState(GoRouterState state) =>
      ParkRoute(parkId: state.pathParameters['parkId']!);

  ParkRoute get _self => this as ParkRoute;

  @override
  String get location =>
      GoRouteData.$location('/parks/${Uri.encodeComponent(_self.parkId)}');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}

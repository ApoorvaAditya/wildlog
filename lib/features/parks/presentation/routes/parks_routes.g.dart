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
          routes: [
            GoRouteData.$route(
              path: 'visits/new',
              hasOverriddenOnExit: false,
              factory: $NewVisitRoute._fromState,
            ),
            GoRouteData.$route(
              path: 'visits/:visitId',
              hasOverriddenOnExit: false,
              factory: $EditVisitRoute._fromState,
            ),
          ],
        ),
      ],
    ),
    GoRouteData.$route(
      path: '/ranking',
      hasOverriddenOnExit: false,
      factory: $RankingRoute._fromState,
    ),
    GoRouteData.$route(
      path: '/calendar',
      hasOverriddenOnExit: false,
      factory: $CalendarRoute._fromState,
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

mixin $NewVisitRoute on GoRouteData {
  static NewVisitRoute _fromState(GoRouterState state) =>
      NewVisitRoute(parkId: state.pathParameters['parkId']!);

  NewVisitRoute get _self => this as NewVisitRoute;

  @override
  String get location => GoRouteData.$location(
    '/parks/${Uri.encodeComponent(_self.parkId)}/visits/new',
  );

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

mixin $EditVisitRoute on GoRouteData {
  static EditVisitRoute _fromState(GoRouterState state) => EditVisitRoute(
    parkId: state.pathParameters['parkId']!,
    visitId: state.pathParameters['visitId']!,
  );

  EditVisitRoute get _self => this as EditVisitRoute;

  @override
  String get location => GoRouteData.$location(
    '/parks/${Uri.encodeComponent(_self.parkId)}/visits/${Uri.encodeComponent(_self.visitId)}',
  );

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

mixin $RankingRoute on GoRouteData {
  static RankingRoute _fromState(GoRouterState state) => const RankingRoute();

  @override
  String get location => GoRouteData.$location('/ranking');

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

mixin $CalendarRoute on GoRouteData {
  static CalendarRoute _fromState(GoRouterState state) => const CalendarRoute();

  @override
  String get location => GoRouteData.$location('/calendar');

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

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counter_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$counterRoute];

RouteBase get $counterRoute => GoRouteData.$route(
  path: '/',
  hasOverriddenOnExit: false,
  factory: $CounterRoute._fromState,
);

mixin $CounterRoute on GoRouteData {
  static CounterRoute _fromState(GoRouterState state) => const CounterRoute();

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

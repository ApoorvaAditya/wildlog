// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posts_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$postsRoute];

RouteBase get $postsRoute => GoRouteData.$route(
  path: '/posts',
  hasOverriddenOnExit: false,
  factory: $PostsRoute._fromState,
);

mixin $PostsRoute on GoRouteData {
  static PostsRoute _fromState(GoRouterState state) => const PostsRoute();

  @override
  String get location => GoRouteData.$location('/posts');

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

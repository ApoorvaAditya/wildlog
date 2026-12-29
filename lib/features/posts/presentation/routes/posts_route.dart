import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/features/posts/presentation/pages/posts_page.dart';

part 'posts_route.g.dart';

/// Typed route for the posts screen: `const PostsRoute().push(context)`.
@TypedGoRoute<PostsRoute>(path: '/posts')
class PostsRoute extends GoRouteData with $PostsRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => const PostsPage();
}

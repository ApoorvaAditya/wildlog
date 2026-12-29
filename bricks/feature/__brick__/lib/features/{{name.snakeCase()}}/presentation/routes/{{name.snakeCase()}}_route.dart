import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/pages/{{name.snakeCase()}}_page.dart';

part '{{name.snakeCase()}}_route.g.dart';

/// Typed route for the {{name.sentenceCase()}} screen. Register `${{name.camelCase()}}Route` in
/// `app/app_router.dart`.
@TypedGoRoute<{{name.pascalCase()}}Route>(path: '/{{name.paramCase()}}')
class {{name.pascalCase()}}Route extends GoRouteData with ${{name.pascalCase()}}Route {
  /// Creates the route.
  const {{name.pascalCase()}}Route();

  @override
  Widget build(BuildContext context, GoRouterState state) => const {{name.pascalCase()}}Page();
}

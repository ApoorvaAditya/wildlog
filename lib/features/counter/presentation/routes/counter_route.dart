import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/features/counter/presentation/pages/counter_page.dart';

part 'counter_route.g.dart';

/// Typed route for the counter screen.
///
/// Navigate with `const CounterRoute().go(context)`; never with string paths.
/// The generated `$counterRoute` is registered in `app/app_router.dart`.
@TypedGoRoute<CounterRoute>(path: '/')
class CounterRoute extends GoRouteData with $CounterRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) =>
      const CounterPage();
}

import 'package:app_core/app_core.dart';
import 'package:cupertino_native_better/cupertino_native_better.dart'
    show CNTabBarRouteObserver;
import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:wildlog/app/not_found_page.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/settings/presentation/routes/settings_route.dart';

/// Builds the app's router.
///
/// Each feature declares its typed routes (`@TypedGoRoute`) in its own
/// `presentation/routes/` folder; register the generated `$xxxRoute` getter
/// here. Unknown locations (bad deep links, typed web URLs) show
/// [NotFoundPage].
///
/// [policy] decides what a signed-out user may open (the default is
/// everything); it is re-evaluated whenever [refreshListenable] notifies, for
/// example when the sign-in state changes.
GoRouter createAppRouter({
  required SessionStatus session,
  required AuthRoutePolicy policy,
  Listenable? refreshListenable,
  String? initialLocation,
}) => GoRouter(
  initialLocation: initialLocation ?? const HomeRoute().location,
  refreshListenable: refreshListenable,
  redirect: (_, state) =>
      policy.redirect(session.state, state.uri).toNullable(),
  routes: [$parksShellRoute, $settingsRoute],
  errorBuilder: (_, _) => const NotFoundPage(),
  // Keeps native Liquid Glass views below sheets and dialogs pushed on top.
  observers: [CNTabBarRouteObserver()],
);

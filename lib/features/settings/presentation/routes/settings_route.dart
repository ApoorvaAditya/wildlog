import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:template/di/injection.dart';
import 'package:template/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:template/features/settings/presentation/pages/settings_page.dart';

part 'settings_route.g.dart';

/// Typed route for the settings screen. Open it with
/// `const SettingsRoute().push(context)`.
@TypedGoRoute<SettingsRoute>(path: '/settings')
class SettingsRoute extends GoRouteData with $SettingsRoute {
  /// Creates the route.
  const new();

  @override
  Widget build(BuildContext context, GoRouterState state) => BlocProvider(
    create: (_) => getIt<OfflineDataBloc>(),
    child: const SettingsPage(),
  );
}

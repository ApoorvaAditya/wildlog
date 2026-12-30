import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

/// A [ParksBloc] whose state the test sets.
class MockParksBloc extends MockBloc<ParksEvent, ParksState>
    implements ParksBloc;

/// A bloc that starts in [state] and then emits [stream].
MockParksBloc parksBlocWith(ParksState state, {Stream<ParksState>? stream}) {
  final bloc = MockParksBloc();
  whenListen(
    bloc,
    stream ?? const Stream<ParksState>.empty(),
    initialState: state,
  );
  return bloc;
}

/// Pumps [page] at `/` under [bloc], in a router that records where the
/// page navigates to in [visited].
Future<void> pumpParksPage(
  WidgetTester tester,
  Widget page, {
  required ParksBloc bloc,
  List<String>? visited,
  ThemeData? theme,
}) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => page),
      for (final path in ['/parks/:parkId', '/settings'])
        GoRoute(
          path: path,
          builder: (_, state) {
            visited?.add(state.uri.path);
            return const Text('elsewhere');
          },
        ),
    ],
  );
  addTearDown(router.dispose);
  return tester.pumpWidget(
    BlocProvider<ParksBloc>.value(
      value: bloc,
      child: MaterialApp.router(
        routerConfig: router,
        theme: theme ?? AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
}

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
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

/// A [VisitsBloc] whose state the test sets.
class MockVisitsBloc extends MockBloc<VisitsEvent, VisitsState>
    implements VisitsBloc;

/// A visits bloc that starts in [state] and then emits [stream].
MockVisitsBloc visitsBlocWith(
  VisitsState state, {
  Stream<VisitsState>? stream,
}) {
  final bloc = MockVisitsBloc();
  whenListen(
    bloc,
    stream ?? const Stream<VisitsState>.empty(),
    initialState: state,
  );
  return bloc;
}

/// Pumps [page] at `/` under [bloc] and [visits] (no visits by default), in
/// a router that records where the page navigates to in [visited].
Future<void> pumpParksPage(
  WidgetTester tester,
  Widget page, {
  required ParksBloc bloc,
  VisitsBloc? visits,
  List<String>? visited,
  ThemeData? theme,
}) {
  final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (_, _) => page),
      for (final path in [
        '/parks/:parkId',
        '/parks/:parkId/visits/:visitId',
        '/settings',
        '/ranking',
        '/calendar',
      ])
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
    MultiBlocProvider(
      providers: [
        BlocProvider<ParksBloc>.value(value: bloc),
        BlocProvider<VisitsBloc>.value(
          value: visits ?? visitsBlocWith(const VisitsState.loaded(visits: [])),
        ),
      ],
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

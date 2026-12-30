import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_share/app_share.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/app/app_router.dart';
import 'package:wildlog/app/not_found_page.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/settings/domain/entities/app_settings.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/pages/settings_page.dart';
import 'package:wildlog/features/stats/presentation/pages/stats_view.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_page.dart';
import 'package:wildlog/infrastructure/session/no_session_status.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../features/parks/presentation/pages/parks_test_app.dart';
import '../helpers/fake_share.dart';

class _MockParksBloc extends MockBloc<ParksEvent, ParksState>
    implements ParksBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

void main() {
  late _MockSettingsBloc settingsBloc;

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    final bloc = _MockParksBloc();
    when(() => bloc.state).thenReturn(const ParksState.loading());
    getIt
      ..registerFactory<ParksBloc>(() => bloc)
      ..registerFactory<VisitsBloc>(
        () => visitsBlocWith(const VisitsState.loaded(visits: [])),
      )
      ..registerSingleton<ShareService>(FakeShareService())
      ..registerFactory<OfflineDataBloc>(() {
        final offline = _MockOfflineBloc();
        when(() => offline.state).thenReturn(const OfflineDataState.idle());
        return offline;
      });
  });

  tearDown(getIt.reset);

  Future<void> pumpRouter(WidgetTester tester, {String? initialLocation}) {
    final router = createAppRouter(
      session: const NoSessionStatus(),
      policy: AuthRoutePolicy.open,
      initialLocation: initialLocation,
    );
    addTearDown(router.dispose);
    return tester.pumpWidget(
      // The real app provides SettingsBloc above MaterialApp.
      BlocProvider<SettingsBloc>.value(
        value: settingsBloc,
        child: MaterialApp.router(
          theme: AppTheme.light(),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
  }

  test('HomeRoute resolves to the root path', () {
    expect(const HomeRoute().location, '/');
  });

  testWidgets('starts on the home screen', (tester) async {
    await pumpRouter(tester);
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets('a park location opens its page', (tester) async {
    await pumpRouter(tester, initialLocation: '/parks/zion');
    expect(find.byType(ParkView), findsOneWidget);
  });

  testWidgets('visit locations open the visit form', (tester) async {
    getIt
      ..registerSingleton<Clock>(FakeClock(DateTime.utc(2026, 12, 30)))
      ..registerSingleton<IdGenerator>(SequentialIdGenerator());
    for (final location in [
      const NewVisitRoute(parkId: 'zion').location,
      const EditVisitRoute(parkId: 'zion', visitId: 'v1').location,
    ]) {
      await pumpRouter(tester, initialLocation: location);
      expect(find.byType(VisitFormPage), findsOneWidget, reason: location);
    }
    expect(
      const EditVisitRoute(parkId: 'zion', visitId: 'v1').location,
      '/parks/zion/visits/v1',
    );
    expect(
      const NewVisitRoute(parkId: 'zion').location,
      '/parks/zion/visits/new',
    );
  });

  testWidgets('unknown locations show NotFoundPage and can go home', (
    tester,
  ) async {
    await pumpRouter(tester, initialLocation: '/does-not-exist');
    expect(find.byType(NotFoundPage), findsOneWidget);

    await tester.tap(find.text('Go to home'));
    // Not pumpAndSettle: the loading spinner animates forever.
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets('the settings button opens SettingsPage', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  testWidgets('the stats button opens StatsView', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Stats'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(StatsView), findsOneWidget);
  });

  group('auth gate', () {
    final policy = AuthRoutePolicy.gated(
      signInLocation: '/settings',
      homeLocation: '/',
    ).getOrElse(() => fail('valid policy'));

    testWidgets('a signed-out user is sent to the sign-in location', (
      tester,
    ) async {
      when(() => settingsBloc.state)
          .thenReturn(const SettingsState.ready(AppSettings.defaults));
      final router = createAppRouter(
        session: const NoSessionStatus(),
        policy: policy,
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        BlocProvider<SettingsBloc>.value(
          value: settingsBloc,
          child: MaterialApp.router(
            theme: AppTheme.light(),
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: router,
          ),
        ),
      );
      await tester.pump();
      expect(find.byType(HomeView), findsNothing);
      expect(find.byType(SettingsPage), findsOneWidget);
    });
  });
}

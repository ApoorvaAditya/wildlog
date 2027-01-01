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
import 'package:wildlog/design_system/field_tab_bar.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/pages/ranking_view.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/ranking/presentation/widgets/ranking_list.dart';
import 'package:wildlog/features/settings/domain/entities/app_settings.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/pages/settings_page.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_page.dart';
import 'package:wildlog/infrastructure/session/no_session_status.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../features/parks/helpers.dart';
import '../features/parks/presentation/pages/parks_test_app.dart';
import '../features/plans/helpers.dart';
import '../features/ranking/helpers.dart';
import '../features/visits/helpers.dart';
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
      ..registerFactory<RankingBloc>(() => rankingBlocWith(rankedOf()))
      ..registerFactory<ParkPlansBloc>(() => plansBlocWith(plannedOf()))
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

  group('with the parks loaded', () {
    final addButton = find.byWidgetPredicate(
      (widget) => widget is Tooltip && widget.message == 'Log a visit',
    );

    /// The text [label] on the tab bar.
    Finder tab(String label) => find.descendant(
      of: find.byType(FieldTabBar),
      matching: find.text(label),
    );

    setUp(() async {
      await getIt.unregister<ParksBloc>();
      getIt
        ..registerFactory<ParksBloc>(() => parksBlocWith(loadedOf()))
        ..registerSingleton<Clock>(FakeClock(DateTime.utc(2026, 12, 30)))
        ..registerSingleton<IdGenerator>(SequentialIdGenerator());
    });

    testWidgets('the tabs switch to the ranking and back', (tester) async {
      await pumpRouter(tester);
      await tester.tap(tab('Ranking'));
      await tester.pumpAndSettle();
      expect(find.byType(RankingView), findsOneWidget);
      expect(find.byType(HomeView), findsNothing);

      await tester.tap(tab('Map'));
      await tester.pumpAndSettle();
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.byType(RankingView), findsNothing);
    });

    for (final (name, location) in [
      ('map', const HomeRoute().location),
      ('ranking', const RankingRoute().location),
    ]) {
      testWidgets('the add button on the $name tab opens the picker and then '
          'the new visit form', (tester) async {
        await pumpRouter(tester, initialLocation: location);
        await tester.pumpAndSettle();
        await tester.tap(addButton);
        await tester.pumpAndSettle();
        expect(find.byType(ParkPicker), findsOneWidget);

        await tester.tap(
          find.descendant(
            of: find.byType(ParkPicker),
            matching: find.widgetWithText(GroupedRow, 'Zion'),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.byType(ParkPicker), findsNothing);
        expect(
          tester.widget<VisitFormPage>(find.byType(VisitFormPage)).parkId,
          'zion',
        );
      });
    }

    testWidgets('a park opened from the ranking goes back to the ranking '
        'after its visit form', (tester) async {
      await getIt.unregister<VisitsBloc>();
      getIt.registerFactory<VisitsBloc>(
        () => visitsBlocWith(VisitsState.loaded(visits: [visitOf()])),
      );
      await pumpRouter(tester, initialLocation: const RankingRoute().location);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(
          of: find.byType(RankingList),
          matching: find.text('Zion'),
        ),
      );
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.text('Log a visit'),
        200,
        scrollable: find
            .descendant(
              of: find.byType(ParkView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log a visit'));
      await tester.pumpAndSettle();
      expect(find.byType(VisitFormPage), findsOneWidget);

      // A new visit comes up over the screen, so it has a cross.
      await tester.tap(find.byType(CloseButton));
      await tester.pumpAndSettle();
      expect(find.byType(ParkView), findsOneWidget);
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.byType(RankingView), findsOneWidget);
    });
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

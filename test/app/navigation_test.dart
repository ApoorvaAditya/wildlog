import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_share/app_share.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/app/app_router.dart';
import 'package:wildlog/app/not_found_page.dart';
import 'package:wildlog/design_system/field_tab_bar.dart';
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
import 'package:wildlog/features/settings/domain/entities/app_settings.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/pages/settings_page.dart';
import 'package:wildlog/features/settings/presentation/routes/settings_route.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_page.dart';
import 'package:wildlog/infrastructure/session/no_session_status.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../features/parks/helpers.dart';
import '../features/parks/presentation/pages/parks_test_app.dart';
import '../features/plans/helpers.dart';
import '../features/ranking/helpers.dart';
import '../helpers/fake_share.dart';

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

/// How pages and sheets move, through the app's real router (ADR 27).
void main() {
  late _MockSettingsBloc settingsBloc;

  setUp(() {
    settingsBloc = _MockSettingsBloc();
    when(() => settingsBloc.state)
        .thenReturn(const SettingsState.ready(AppSettings.defaults));
    getIt
      ..registerFactory<ParksBloc>(() => parksBlocWith(loadedOf()))
      ..registerFactory<VisitsBloc>(
        () => visitsBlocWith(const VisitsState.loaded(visits: [])),
      )
      ..registerFactory<RankingBloc>(() => rankingBlocWith(rankedOf()))
      ..registerFactory<ParkPlansBloc>(() => plansBlocWith(plannedOf()))
      ..registerSingleton<ShareService>(FakeShareService())
      ..registerSingleton<Clock>(FakeClock(DateTime.utc(2026, 12, 30)))
      ..registerSingleton<IdGenerator>(SequentialIdGenerator())
      ..registerFactory<OfflineDataBloc>(() {
        final offline = _MockOfflineBloc();
        when(() => offline.state).thenReturn(const OfflineDataState.idle());
        return offline;
      });
  });

  tearDown(getIt.reset);

  Future<GoRouter> pump(
    WidgetTester tester,
    TargetPlatform platform, {
    String? at,
  }) async {
    final router = createAppRouter(
      session: const NoSessionStatus(),
      policy: AuthRoutePolicy.open,
      initialLocation: at,
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      BlocProvider<SettingsBloc>.value(
        value: settingsBloc,
        child: MaterialApp.router(
          theme: AppTheme.light().copyWith(platform: platform),
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    return router;
  }

  Future<void> halfway(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 150));
  }

  Finder tab(String label) =>
      find.descendant(of: find.byType(FieldTabBar), matching: find.text(label));

  final park = const ParkRoute(parkId: 'zion').location;
  final newVisit = const NewVisitRoute(parkId: 'zion').location;

  group('on iOS', () {
    for (final (name, location, page) in [
      ('a park page', park, ParkView),
      ('the settings', const SettingsRoute().location, SettingsPage),
    ]) {
      testWidgets('$name slides in from the right, pushing the tab aside, and '
          'an edge swipe goes back', (tester) async {
        final router = await pump(tester, TargetPlatform.iOS);
        router.push<void>(location).ignore();
        await halfway(tester);

        final coming = tester.getTopLeft(find.byType(page));
        expect(coming.dx, greaterThan(0));
        expect(coming.dy, 0);
        expect(tester.getTopLeft(find.byType(HomeView)).dx, lessThan(0));

        await tester.pumpAndSettle();
        await tester.dragFrom(const Offset(5, 300), const Offset(700, 0));
        await tester.pumpAndSettle();
        expect(find.byType(page), findsNothing);
        expect(tester.getTopLeft(find.byType(HomeView)), Offset.zero);
      });
    }

    testWidgets('an unknown location slides in like any page, and leads home', (
      tester,
    ) async {
      final router = await pump(tester, TargetPlatform.iOS);
      router.push<void>('/nowhere').ignore();
      await halfway(tester);

      expect(tester.getTopLeft(find.byType(NotFoundPage)).dx, greaterThan(0));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Go to home'));
      await tester.pumpAndSettle();
      expect(find.byType(NotFoundPage), findsNothing);
      expect(find.byType(HomeView), findsOneWidget);
    });

    testWidgets('a new visit rises from the bottom, and no swipe from the '
        'edge throws it away', (tester) async {
      final router = await pump(tester, TargetPlatform.iOS, at: park);
      router.push<void>(newVisit).ignore();
      await halfway(tester);

      final coming = tester.getTopLeft(find.byType(VisitFormPage));
      expect(coming.dx, 0);
      expect(coming.dy, greaterThan(0));

      await tester.pumpAndSettle();
      await tester.dragFrom(const Offset(5, 300), const Offset(700, 0));
      await tester.pumpAndSettle();
      expect(find.byType(VisitFormPage), findsOneWidget);
    });
  });

  group('on Android', () {
    /// What the system sends while a finger drags back from the edge.
    Future<void> backGesture(
      WidgetTester tester,
      String step, [
      double progress = 0,
    ]) => tester.binding.defaultBinaryMessenger.handlePlatformMessage(
      SystemChannels.backGesture.name,
      const StandardMethodCodec().encodeMethodCall(
        MethodCall(step, <String, Object>{
          'touchOffset': const <double>[5, 300],
          'progress': progress,
          'swipeEdge': 0,
        }),
      ),
      (_) {},
    );

    testWidgets('the back gesture shows the tab under a park page', (
      tester,
    ) async {
      final router = await pump(tester, TargetPlatform.android);
      router.push<void>(park).ignore();
      await tester.pumpAndSettle();
      expect(find.byType(HomeView), findsNothing);

      await backGesture(tester, 'startBackGesture');
      await tester.pump();
      await backGesture(tester, 'updateBackGestureProgress', 0.5);
      await tester.pump();
      expect(find.byType(HomeView), findsOneWidget);

      await backGesture(tester, 'commitBackGesture');
      await tester.pumpAndSettle();
      expect(find.byType(ParkView), findsNothing);
    }, variant: TargetPlatformVariant.only(TargetPlatform.android));

    testWidgets('with animations removed a page is there almost at once', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      final router = await pump(tester, TargetPlatform.android);
      router.push<void>(park).ignore();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 60));

      expect(find.byType(HomeView), findsNothing);
      expect(tester.getTopLeft(find.byType(ParkView)), Offset.zero);
    });
  });

  for (final platform in [TargetPlatform.iOS, TargetPlatform.android]) {
    group('on ${platform.name}', () {
      testWidgets('tabs switch in place', (tester) async {
        await pump(tester, platform);
        await tester.tap(tab('Ranking'));
        await tester.pump();
        await tester.pump();

        expect(tester.getTopLeft(find.byType(RankingView)), Offset.zero);
        expect(find.byType(HomeView), findsNothing);
      });

      testWidgets('the system back closes the park picker and nothing else', (
        tester,
      ) async {
        await pump(tester, platform, at: const RankingRoute().location);
        await tester.tap(find.bySemanticsLabel('Log a visit'));
        await tester.pumpAndSettle();
        expect(find.byType(ParkPicker), findsOneWidget);

        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(find.byType(ParkPicker), findsNothing);
        expect(find.byType(RankingView), findsOneWidget);
        expect(find.byType(VisitFormPage), findsNothing);
      });

      testWidgets('the park picker covers the tab bar and closes without '
          'opening a form', (tester) async {
        await pump(tester, platform);
        await tester.tap(find.bySemanticsLabel('Log a visit'));
        await tester.pumpAndSettle();

        // Where the tab bar was, there is the sheet.
        expect(find.byType(FieldTabBar).hitTestable(), findsNothing);
        await tester.tapAt(const Offset(10, 10));
        await tester.pumpAndSettle();
        expect(find.byType(ParkPicker), findsNothing);
        expect(find.byType(VisitFormPage), findsNothing);
      });
    });
  }
}

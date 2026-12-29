import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/app/app_router.dart';
import 'package:template/app/not_found_page.dart';
import 'package:template/di/injection.dart';
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart';
import 'package:template/features/counter/presentation/pages/counter_view.dart';
import 'package:template/features/counter/presentation/routes/counter_route.dart';
import 'package:template/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:template/features/posts/presentation/bloc/posts_bloc.dart';
import 'package:template/features/posts/presentation/pages/posts_page.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:template/features/settings/presentation/pages/settings_page.dart';
import 'package:template/infrastructure/session/no_session_status.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/app_theme.dart';

class _MockCounterBloc extends MockBloc<CounterEvent, CounterState>
    implements CounterBloc;

class _MockPostsBloc extends MockBloc<PostsEvent, PostsState>
    implements PostsBloc;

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
    final bloc = _MockCounterBloc();
    when(() => bloc.state).thenReturn(const CounterState.loading());
    getIt
      ..registerFactory<CounterBloc>(() => bloc)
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

  test('CounterRoute resolves to the root path', () {
    expect(const CounterRoute().location, '/');
  });

  testWidgets('starts on the counter screen', (tester) async {
    await pumpRouter(tester);
    expect(find.byType(CounterView), findsOneWidget);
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
    expect(find.byType(CounterView), findsOneWidget);
  });

  testWidgets('the posts button opens PostsPage', (tester) async {
    final postsBloc = _MockPostsBloc();
    when(() => postsBloc.state).thenReturn(const PostsState.empty());
    getIt.registerFactory<PostsBloc>(() => postsBloc);

    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open posts'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(PostsPage), findsOneWidget);
  });

  testWidgets('the settings button opens SettingsPage', (tester) async {
    await pumpRouter(tester);
    await tester.tap(find.byTooltip('Open settings'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.byType(SettingsPage), findsOneWidget);
  });

  group('auth gate', () {
    final policy = AuthRoutePolicy.gated(
      signInLocation: '/posts',
      homeLocation: '/',
    ).getOrElse(() => fail('valid policy'));

    testWidgets('a signed-out user is sent to the sign-in location', (
      tester,
    ) async {
      when(() => settingsBloc.state)
          .thenReturn(const SettingsState.ready(AppSettings.defaults));
      getIt.registerFactory<PostsBloc>(() {
        final posts = _MockPostsBloc();
        when(() => posts.state).thenReturn(const PostsState.loading());
        return posts;
      });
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
      expect(find.byType(CounterView), findsNothing);
      expect(find.byType(PostsPage), findsOneWidget);
    });
  });
}

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:app_share/app_share.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/field_tab_bar.dart';
import 'package:wildlog/di/injection.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/calendar_view.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/routes/parks_routes.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/fake_share.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

/// Pumps the app's own parks routes, starting at `location`.
Future<void> _pumpRoutes(
  WidgetTester tester,
  String location, {
  Locale locale = const Locale('en'),
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) {
  getIt
    ..registerFactory<ParksBloc>(() => parksBlocWith(loadedOf()))
    ..registerFactory<VisitsBloc>(
      () => visitsBlocWith(const VisitsState.loaded(visits: [])),
    )
    ..registerSingleton<Clock>(FakeClock(DateTime(2027, 1, 15)))
    ..registerSingleton<ShareService>(FakeShareService());
  final router = GoRouter(
    initialLocation: location,
    routes: [$parksShellRoute],
  );
  addTearDown(router.dispose);
  return tester.pumpWidget(
    MaterialApp.router(
      routerConfig: router,
      theme: AppTheme.light(),
      locale: locale,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: direction, child: child!),
      ),
    ),
  );
}

Finder _tab(String label) =>
    find.descendant(of: find.byType(FieldTabBar), matching: find.text(label));

void main() {
  tearDown(getIt.reset);

  test('the calendar has its location', () {
    expect(const CalendarRoute().location, '/calendar');
  });

  testWidgets('the third tab is the calendar', (tester) async {
    await _pumpRoutes(tester, '/');
    await tester.pumpAndSettle();

    await tester.tap(_tab('Calendar'));
    await tester.pumpAndSettle();

    expect(find.byType(CalendarView), findsOneWidget);
    expect(
      tester.widget<FieldTabBar>(find.byType(FieldTabBar)).selectedIndex,
      2,
    );

    await tester.tap(_tab('Map'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeView), findsOneWidget);
  });

  testWidgets('is in Spanish', (tester) async {
    await _pumpRoutes(tester, '/calendar', locale: const Locale('es'));
    await tester.pumpAndSettle();

    expect(_tab('Calendario'), findsOneWidget);
    expect(find.text('enero de 2027'), findsOneWidget);
    expect(find.text('No hay visitas registradas en 2027.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final direction in TextDirection.values) {
    testWidgets('three tabs fit 2x text on a narrow phone '
        '(${direction.name})', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(320, 640);
      addTearDown(tester.view.reset);
      await _pumpRoutes(
        tester,
        '/calendar',
        locale: const Locale('es'),
        scale: 2,
        direction: direction,
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final bar = tester.getRect(find.byType(FieldTabBar));
      for (final label in ['Mapa', 'Clasificación', 'Calendario']) {
        final target = tester.getRect(
          find.ancestor(of: _tab(label), matching: find.byType(InkWell)),
        );
        expect(target.width, greaterThanOrEqualTo(48), reason: label);
        expect(target.height, greaterThanOrEqualTo(48), reason: label);
        final text = tester.getRect(_tab(label));
        expect(text.left, greaterThanOrEqualTo(bar.left), reason: label);
        expect(text.right, lessThanOrEqualTo(bar.right), reason: label);
      }
    });
  }
}

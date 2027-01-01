import 'package:app_core/app_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/widgets/main_scaffold.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../helpers.dart';
import '../pages/parks_test_app.dart';

/// Pumps the frame of `tab` at phone size, in a router that records where it
/// goes in `visited`.
Future<void> _pump(
  WidgetTester tester, {
  required ParksBloc bloc,
  MainTab tab = MainTab.map,
  List<String>? visited,
  ThemeData? theme,
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(390, 720);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/start',
    routes: [
      GoRoute(
        path: '/start',
        builder: (_, _) => MainScaffold(
          tab: tab,
          actions: const [Text('action')],
          slivers: const [
            SliverToBoxAdapter(child: Text('body')),
            SliverToBoxAdapter(child: SizedBox(height: 2000)),
          ],
        ),
      ),
      for (final path in [
        '/',
        '/ranking',
        '/settings',
        '/parks/:parkId/visits/new',
      ])
        GoRoute(
          path: path,
          builder: (_, state) {
            visited?.add(state.uri.path);
            return const Scaffold(body: Text('elsewhere'));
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
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(scale)),
          child: Directionality(
            textDirection: direction,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('frames the body with the header and the tab bar', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, bloc: parksBlocWith(loadedOf()));

    expect(find.byType(ContourBackdrop), findsOneWidget);
    expect(find.text('body'), findsOneWidget);
    expect(find.text('United States'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Wildlog')),
      isSemantics(label: 'Wildlog', isHeader: true),
    );
    expect(find.byTooltip('Open settings'), findsOneWidget);
    expect(find.text('Map'), findsOneWidget);
    expect(find.text('Ranking'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('the header scrolls away with the content', (tester) async {
    await _pump(tester, bloc: parksBlocWith(loadedOf()));
    expect(find.text('Wildlog').hitTestable(), findsOneWidget);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -400));
    await tester.pump();

    expect(find.text('Wildlog').hitTestable(), findsNothing);
    expect(find.byTooltip('Open settings').hitTestable(), findsNothing);
    expect(find.text('Map').hitTestable(), findsOneWidget);
  });

  testWidgets('keeps the same room at both sides', (tester) async {
    await _pump(tester, bloc: parksBlocWith(loadedOf()));

    expect(tester.getTopLeft(find.text('body')).dx, 16);
    expect(tester.getTopLeft(find.text('Wildlog')).dx, 16);
    // A Material icon button keeps 4 of its 48 free around what it shows.
    expect(
      tester.getTopRight(find.byTooltip('Open settings')).dx,
      greaterThanOrEqualTo(390 - 16 - 4),
    );
    expect(
      tester.getCenter(find.text('action')).dx,
      lessThan(tester.getCenter(find.byTooltip('Open settings')).dx),
    );
  });

  testWidgets('choosing a country tells the bloc', (tester) async {
    final canada = countryOf('CA', 'Canada');
    final bloc = parksBlocWith(
      ParksState.loaded(
        countries: NonEmptyList.fromList([unitedStates, canada])
            .getOrElse(() => fail('no country')),
        overview: overviewOf(),
      ),
    );
    await _pump(tester, bloc: bloc);

    await tester.tap(find.text('United States'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Canada').last);
    await tester.pumpAndSettle();

    verify(() => bloc.add(ParksEvent.countryChosen(canada))).called(1);
  });

  testWidgets('the settings button opens the settings', (tester) async {
    final visited = <String>[];
    await _pump(tester, bloc: parksBlocWith(loadedOf()), visited: visited);

    await tester.tap(find.byTooltip('Open settings'));
    await tester.pumpAndSettle();

    expect(visited, ['/settings']);
  });

  for (final (tab, label, location) in [
    (MainTab.map, 'Ranking', '/ranking'),
    (MainTab.ranking, 'Map', '/'),
  ]) {
    testWidgets('on ${tab.name}, the $label tab goes to $location', (
      tester,
    ) async {
      final visited = <String>[];
      await _pump(
        tester,
        tab: tab,
        bloc: parksBlocWith(loadedOf()),
        visited: visited,
      );

      await tester.tap(find.text(label));
      await tester.pumpAndSettle();

      expect(visited.toSet(), {location});
    });
  }

  for (final tab in MainTab.values) {
    testWidgets('marks the ${tab.name} tab as selected', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, tab: tab, bloc: parksBlocWith(loadedOf()));

      for (final (other, label) in [
        (MainTab.map, 'Map'),
        (MainTab.ranking, 'Ranking'),
      ]) {
        expect(
          tester.getSemantics(find.bySemanticsLabel(label)),
          isSemantics(hasSelectedState: true, isSelected: other == tab),
        );
      }
      semantics.dispose();
    });
  }

  for (final (name, state) in [
    ('starting', const ParksState.initial()),
    ('loading', const ParksState.loading()),
    ('failed', const ParksState.error(ParkFailure.catalogUnavailable())),
  ]) {
    testWidgets('add is off while $name; settings still open', (tester) async {
      final semantics = tester.ensureSemantics();
      final visited = <String>[];
      await _pump(tester, bloc: parksBlocWith(state), visited: visited);

      expect(find.text('Wildlog'), findsOneWidget);
      expect(find.text('United States'), findsNothing);
      expect(
        tester.getSemantics(find.bySemanticsLabel('Log a visit')),
        isSemantics(
          hasEnabledState: true,
          isEnabled: false,
          hasTapAction: false,
        ),
      );
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byType(ParkPicker), findsNothing);

      await tester.tap(find.byTooltip('Open settings'));
      await tester.pumpAndSettle();
      expect(visited, ['/settings']);
      semantics.dispose();
    });
  }

  testWidgets('add asks for a park, then opens a new visit to it', (
    tester,
  ) async {
    final visited = <String>[];
    await _pump(tester, bloc: parksBlocWith(loadedOf()), visited: visited);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    expect(find.byType(ParkPicker), findsOneWidget);
    await tester.tap(find.text('Zion'));
    await tester.pumpAndSettle();

    expect(find.byType(ParkPicker), findsNothing);
    expect(visited, ['/parks/zion/visits/new']);
  });

  testWidgets('closing the park picker does nothing', (tester) async {
    final visited = <String>[];
    await _pump(tester, bloc: parksBlocWith(loadedOf()), visited: visited);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();

    expect(find.byType(ParkPicker), findsNothing);
    expect(find.text('body'), findsOneWidget);
    expect(visited, isEmpty);
  });

  testWidgets('reports a status that could not be saved', (tester) async {
    await _pump(
      tester,
      bloc: parksBlocWith(
        loadedOf(),
        stream: Stream.value(
          loadedOf(const {}, const Some(ParkFailure.storage())),
        ),
      ),
    );
    await tester.pump();

    expect(
      find.text("Your park statuses couldn't be read or saved on this device."),
      findsOneWidget,
    );
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, bloc: parksBlocWith(loadedOf()), theme: theme);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }

  for (final direction in TextDirection.values) {
    testWidgets('fits 2x text on a phone (${direction.name})', (tester) async {
      await _pump(
        tester,
        bloc: parksBlocWith(loadedOf()),
        scale: 2,
        direction: direction,
      );

      expect(tester.takeException(), isNull);
      final settings = tester.getCenter(find.byTooltip('Open settings')).dx;
      final title = tester.getCenter(find.text('Wildlog')).dx;
      expect(
        settings,
        direction == TextDirection.ltr ? greaterThan(title) : lessThan(title),
      );
    });
  }
}

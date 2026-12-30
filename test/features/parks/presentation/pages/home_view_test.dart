import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/globe/park_globe.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/fake_globe.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

void main() {
  final loaded = loadedOf({
    'zion': ParkStatus.completed,
    'yosemite': ParkStatus.needToGoBack,
  });

  /// Switches the home screen to the flat map.
  Future<void> showMap(WidgetTester tester) async {
    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
  }

  testWidgets('starts on the globe and taps on it open parks', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await tester.pump();
    expect(find.byType(ParkGlobe), findsOneWidget);
    expect(find.byType(ParkMap), findsNothing);
    expect(FakeGlobe.current.count('parks'), 1);
    FakeGlobe.current.tap(37.31, -113.04);
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion']);
  });

  testWidgets('shows the counts and the map', (tester) async {
    await pumpParksPage(tester, const HomeView(), bloc: parksBlocWith(loaded));
    await showMap(tester);

    final semantics = tester.ensureSemantics();
    expect(find.text('Wildlog'), findsOneWidget);
    expect(find.text('1 / 3', findRichText: true), findsOneWidget);
    expect(find.text('parks completed'), findsOneWidget);
    expect(find.bySemanticsLabel('1 of 3 parks completed'), findsOneWidget);
    expect(find.bySemanticsLabel('Mostly complete: 0'), findsOneWidget);
    expect(find.bySemanticsLabel('Need to go back: 1'), findsOneWidget);
    expect(find.bySemanticsLabel('Not visited: 1'), findsOneWidget);
    expect(find.byType(ParkMap), findsOneWidget);
    expect(find.text('Not on the map'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('switches to the list and opens a park', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );

    await tester.tap(find.text('List'));
    await tester.pumpAndSettle();
    expect(find.byType(ParkMap), findsNothing);
    expect(find.text('UT · Completed'), findsOneWidget);

    await tester.tap(find.text('Zion'));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion']);
  });

  testWidgets('a pin on the map opens its park', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await showMap(tester);
    final map = find
        .descendant(
          of: find.byType(ParkMap),
          matching: find.byType(CustomPaint),
        )
        .first;
    final box = tester.renderObject<RenderBox>(map);
    final zion = ParkMapLayout.of(
      overviewOf(),
      const UsMap(),
    ).placed.firstWhere((p) => p.park.id.value == 'zion').position;
    final scale = box.size.width / 975;

    // Off every pin: nothing opens.
    await tester.tapAt(box.localToGlobal(const Offset(5, 5)));
    await tester.pumpAndSettle();
    expect(visited, isEmpty);

    await tester.tapAt(box.localToGlobal(zion * scale));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion']);
  });

  testWidgets('a park off the map opens from its chip', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await showMap(tester);
    await tester.ensureVisible(find.text('American Samoa'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('American Samoa'));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/american-samoa']);
  });

  testWidgets('opens settings', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    tester
        .widgetList<AdaptiveIconButton>(find.byType(AdaptiveIconButton))
        .singleWhere((button) => button.label == 'Open settings')
        .onPressed
        ?.call();
    await tester.pumpAndSettle();
    expect(visited, ['/settings']);
  });

  testWidgets('opens the stats', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    tester
        .widgetList<AdaptiveIconButton>(find.byType(AdaptiveIconButton))
        .singleWhere((button) => button.label == 'Stats')
        .onPressed
        ?.call();
    await tester.pumpAndSettle();
    expect(visited, ['/stats']);
  });

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(const ParksState.loading()),
    );
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('shows an error with a retry', (tester) async {
    final bloc = parksBlocWith(
      const ParksState.error(ParkFailure.catalogUnavailable()),
    );
    await pumpParksPage(tester, const HomeView(), bloc: bloc);
    expect(
      find.text("Wildlog couldn't read its list of parks."),
      findsOneWidget,
    );

    tester
        .widget<AdaptiveButton>(find.byType(AdaptiveButton))
        .onPressed
        ?.call();
    verify(() => bloc.add(const ParksEvent.started())).called(1);
  });

  testWidgets('reports a status that could not be saved', (tester) async {
    await pumpParksPage(
      tester,
      const HomeView(),
      bloc: parksBlocWith(
        loaded,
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
      await pumpParksPage(
        tester,
        const HomeView(),
        bloc: parksBlocWith(loaded),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await tester.tap(find.text('List'));
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      semantics.dispose();
    });
  }

  group('with more than one country', () {
    final canada = countryOf('CA', 'Canada');
    final countries = NonEmptyList.fromList([unitedStates, canada])
        .getOrElse(() => fail('no country'));

    testWidgets('offers the countries and chooses one', (tester) async {
      final bloc = parksBlocWith(
        ParksState.loaded(countries: countries, overview: overviewOf()),
      );
      await pumpParksPage(tester, const HomeView(), bloc: bloc);
      await tester.tap(find.text('United States'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Canada').last);
      await tester.pumpAndSettle();
      verify(() => bloc.add(ParksEvent.countryChosen(canada))).called(1);
    });

    testWidgets('a country without a flat map is a list', (tester) async {
      final overview = ParkOverview(
        catalog: ParkCatalog(
          country: canada,
          parks: NonEmptyList.fromList([
            parkOf(
              id: 'ca-banff',
              name: 'Banff',
              regions: const ['CA-AB'],
              country: canada,
            ),
          ]).getOrElse(() => fail('no park')),
        ),
        progress: progressOf({}),
      );
      await pumpParksPage(
        tester,
        const HomeView(),
        bloc: parksBlocWith(
          ParksState.loaded(countries: countries, overview: overview),
        ),
      );
      expect(find.byType(ParkMap), findsNothing);
      expect(find.text('Map'), findsNothing);
      expect(find.byType(ParkGlobe), findsOneWidget);
      await tester.tap(find.text('List'));
      await tester.pumpAndSettle();
      expect(find.text('Banff'), findsOneWidget);
      expect(find.text('AB'), findsNothing);
    });
  });
}

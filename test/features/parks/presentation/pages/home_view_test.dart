import 'dart:io';

import 'package:app_core/app_core.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/field_tab_bar.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/map/country_map.dart';
import 'package:wildlog/features/parks/presentation/map/park_map_layout.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_counts.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_map.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_badge.dart';
import 'package:wildlog/features/stats/presentation/widgets/park_photo_stamp.dart';
import 'package:wildlog/features/stats/presentation/widgets/share_map_button.dart';
import 'package:wildlog/features/stats/presentation/widgets/stats_section.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/fake_share.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

void main() {
  final loaded = loadedOf({
    'zion': ParkStatus.completed,
    'yosemite': ParkStatus.needToGoBack,
  });

  late FakeShareService share;
  setUp(() => share = FakeShareService());

  Widget home() => HomeView(share: share);

  /// A screen tall enough that everything the home screen scrolls is built.
  void useTallScreen(WidgetTester tester) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(800, 4000);
    addTearDown(tester.view.reset);
  }

  /// The add button beside the tab bar.
  final addButton = find.byWidgetPredicate(
    (widget) => widget is Tooltip && widget.message == 'Log a visit',
  );

  /// The text [label] on the tab bar.
  Finder tab(String label) =>
      find.descendant(of: find.byType(FieldTabBar), matching: find.text(label));

  testWidgets('shows the name, the country, the counts and the map', (
    tester,
  ) async {
    await pumpParksPage(tester, home(), bloc: parksBlocWith(loaded));

    final semantics = tester.ensureSemantics();
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Text &&
            widget.data == 'Wildlog' &&
            widget.style?.fontFamily == AppTheme.slabFont,
      ),
      findsOneWidget,
    );
    expect(find.text('United States'), findsOneWidget);
    expect(find.text('2 / 3  67%', findRichText: true), findsOneWidget);
    expect(find.text('parks visited'), findsOneWidget);
    // A status's count and share share a line.
    expect(find.text('1 33%', findRichText: true), findsNWidgets(3));
    expect(find.text('Mostly'), findsOneWidget);
    expect(find.text('Go back'), findsOneWidget);
    expect(find.bySemanticsLabel('2 of 3 parks visited, 67%'), findsOneWidget);
    expect(find.bySemanticsLabel('Completed: 1, 33%'), findsOneWidget);
    expect(find.bySemanticsLabel('Mostly complete: 0, 0%'), findsOneWidget);
    expect(find.bySemanticsLabel('Need to go back: 1, 33%'), findsOneWidget);
    expect(find.bySemanticsLabel('Not visited: 1, 33%'), findsOneWidget);
    expect(find.byType(ParkMap), findsOneWidget);
    expect(find.byType(ParkList), findsNothing);
    expect(find.text('American Samoa'), findsOneWidget);
    expect(find.text('0/1 · 0%'), findsOneWidget);
    expect(find.text('Not on the map'), findsNothing);
    expect(tab('Map'), findsOneWidget);
    expect(tab('Ranking'), findsOneWidget);
    semantics.dispose();
  });

  for (final width in [360.0, 430.0]) {
    testWidgets('the milestones make four rows of four, $width wide', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = Size(width, 4000);
      addTearDown(tester.view.reset);
      final catalog =
          decodeJsonModel(
                File('assets/parks/us.json').readAsStringSync(),
                ParkCatalogModel.fromJson,
              )
              .flatMap((m) => m.toDomain(unitedStates))
              .getOrElse(() => fail('invalid us.json'));
      await pumpParksPage(
        tester,
        home(),
        bloc: parksBlocWith(
          ParksState.loaded(
            countries: NonEmptyList.of(unitedStates),
            overview: ParkOverview(
              catalog: catalog,
              progress: progressOf(const {}),
            ),
          ),
        ),
      );

      final badges = find.byType(MilestoneBadge);
      expect(badges, findsNWidgets(16));
      final rows = <double, int>{};
      for (var i = 0; i < 16; i++) {
        final top = tester.getTopLeft(badges.at(i)).dy;
        rows[top] = (rows[top] ?? 0) + 1;
        expect(
          tester.getSize(badges.at(i)).width,
          greaterThanOrEqualTo(MilestoneBadge.size),
        );
      }
      expect(rows.values, [4, 4, 4, 4]);
    });
  }

  for (final (name, statuses, shares) in [
    (
      'three statuses, a park each',
      {'zion': ParkStatus.completed, 'yosemite': ParkStatus.needToGoBack},
      [1, 1, 1],
    ),
    (
      'two parks of three mostly complete',
      {
        'zion': ParkStatus.mostlyComplete,
        'yosemite': ParkStatus.mostlyComplete,
      },
      [2, 1],
    ),
  ]) {
    testWidgets('the bar is split by status: $name', (tester) async {
      await pumpParksPage(
        tester,
        home(),
        bloc: parksBlocWith(loadedOf(statuses)),
      );
      final counts = find.byType(ParkCounts);
      final parts = find.descendant(
        of: counts,
        matching: find.byType(Container),
      );
      final widths = [for (final part in parts.evaluate()) part.size!.width];
      expect(widths, hasLength(shares.length));
      for (final (i, share) in shares.indexed) {
        expect(
          widths[i] / widths.last,
          moreOrLessEquals(share / shares.last, epsilon: 0.01),
        );
      }
      // It fills the width.
      expect(tester.getRect(parts.first).left, tester.getRect(counts).left);
      expect(
        tester.getRect(parts.last).right,
        moreOrLessEquals(tester.getRect(counts).right),
      );
    });
  }

  for (final (scale, rows) in [(1.0, 1), (2.0, 2)]) {
    testWidgets('the counts take $rows row(s) at $scale x text', (
      tester,
    ) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearAllTestValues);
      await pumpParksPage(tester, home(), bloc: parksBlocWith(loaded));
      final tops = {
        for (final label in ['Completed', 'Mostly', 'Go back', 'Not visited'])
          tester
              .getTopLeft(
                find.descendant(
                  of: find.byType(ParkCounts),
                  matching: find.text(label),
                ),
              )
              .dy,
      };
      expect(tops, hasLength(rows));
    });
  }

  testWidgets('a status lists its parks, and a tap opens one', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await tester.tap(find.bySemanticsLabel('Completed: 1, 33%'));
    await tester.pumpAndSettle();
    final list = find.byType(ParkList);
    expect(
      find.descendant(of: list, matching: find.text('Zion')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: list, matching: find.text('Yosemite')),
      findsNothing,
    );

    await tester.tap(find.descendant(of: list, matching: find.text('Zion')));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion']);
    expect(find.byType(ParkList), findsNothing);
  });

  testWidgets('a status with no parks says so, and closing opens nothing', (
    tester,
  ) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
      theme: ThemeData(platform: TargetPlatform.iOS),
    );
    await tester.tap(find.bySemanticsLabel('Mostly complete: 0, 0%'));
    await tester.pumpAndSettle();
    expect(find.text('No parks have this status.'), findsOneWidget);

    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text('No parks have this status.'), findsNothing);
    expect(visited, isEmpty);
  });

  testWidgets('screen readers can open the list of a status', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpParksPage(tester, home(), bloc: parksBlocWith(loaded));
    final card = find.bySemanticsLabel('Completed: 1, 33%');
    expect(
      tester.getSemantics(card),
      isSemantics(
        isButton: true,
        hasTapAction: true,
        hint: 'Lists these parks',
      ),
    );
    tester.platformDispatcher.onSemanticsActionEvent!(
      SemanticsActionEvent(
        type: SemanticsAction.tap,
        viewId: tester.view.viewId,
        nodeId: tester.getSemantics(card).id,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ParkList), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('shows the stats under the map', (tester) async {
    useTallScreen(tester);
    await pumpParksPage(tester, home(), bloc: parksBlocWith(loaded));

    final button = tester.widget<ShareMapButton>(find.byType(ShareMapButton));
    expect(button.share, same(share));
    expect(
      tester.getTopLeft(find.text('Your stats')).dy,
      greaterThan(tester.getBottomLeft(find.byType(ParkMap)).dy),
    );
    expect(
      tester.getTopLeft(find.byType(StatsSection)).dy,
      greaterThan(tester.getTopLeft(find.text('Your stats')).dy),
    );
  });

  testWidgets('a photo stamp of a year opens its park', (tester) async {
    useTallScreen(tester);
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visits: visitsBlocWith(VisitsState.loaded(visits: [fullVisit()])),
      visited: visited,
    );
    final stamp = find.byType(ParkPhotoStamp);
    await tester.ensureVisible(stamp);
    await tester.pumpAndSettle();

    await tester.tap(stamp);
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion']);
  });

  testWidgets('a pin on the map opens its park', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    final map = find.byType(ZoomableParkMap);
    await tester.ensureVisible(map);
    await tester.pumpAndSettle();
    final box = tester.renderObject<RenderBox>(map);
    final zion = ParkMapLayout.of(
      overviewOf(),
      const UsMap(),
    ).main.placed.firstWhere((p) => p.park.id.value == 'zion').position;

    // Off every pin: nothing opens.
    // The map waits for a second tap, which would zoom.
    await tester.tapAt(box.localToGlobal(const Offset(5, 5)));
    await tester.pumpAndSettle(kDoubleTapTimeout);
    expect(visited, isEmpty);

    await tester.tapAt(
      box.localToGlobal(zion.scale(box.size.width, box.size.height)),
    );
    await tester.pumpAndSettle(kDoubleTapTimeout);
    expect(visited, ['/parks/zion']);
  });

  testWidgets('an inset with one park opens it', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    final card = find.descendant(
      of: find.byType(ParkMap),
      matching: find.text('American Samoa'),
    );
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(visited, ['/parks/american-samoa']);
  });

  testWidgets('opens settings', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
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

  testWidgets('the ranking tab goes to the ranking', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await tester.tap(tab('Ranking'));
    await tester.pumpAndSettle();
    expect(visited, ['/ranking']);
  });

  testWidgets('the add button asks for the park, then opens the form', (
    tester,
  ) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await tester.tap(addButton);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(ParkPicker),
        matching: find.widgetWithText(GroupedRow, 'Zion'),
      ),
    );
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion/visits/new']);
  });

  testWidgets('closing the park picker adds nothing', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );
    await tester.tap(addButton);
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(find.byType(ParkPicker), findsNothing);
    expect(visited, isEmpty);
  });

  testWidgets('screen readers can use the tabs and the add button', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpParksPage(tester, home(), bloc: parksBlocWith(loaded));
    for (final label in ['Map', 'Ranking', 'Log a visit']) {
      expect(
        tester.getSemantics(find.bySemanticsLabel(label)),
        isSemantics(isButton: true, hasTapAction: true),
        reason: label,
      );
    }
    semantics.dispose();
  });

  testWidgets('shows a spinner while loading', (tester) async {
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(const ParksState.loading()),
    );
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    expect(find.bySemanticsLabel('Share map'), findsNothing);
    expect(find.byTooltip('Share map'), findsNothing);
    // There is no park to add a visit to yet.
    await tester.tap(addButton);
    await tester.pump();
    expect(find.byType(ParkPicker), findsNothing);
  });

  testWidgets('waits for the visits before the stats', (tester) async {
    useTallScreen(tester);
    await pumpParksPage(
      tester,
      home(),
      bloc: parksBlocWith(loaded),
      visits: visitsBlocWith(const VisitsState.loading()),
    );
    expect(find.byType(ParkMap), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows an error with a retry', (tester) async {
    final bloc = parksBlocWith(
      const ParksState.error(ParkFailure.catalogUnavailable()),
    );
    await pumpParksPage(tester, home(), bloc: bloc);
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
      home(),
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
        home(),
        bloc: parksBlocWith(loaded),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      // Down to the stats under the map.
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -600));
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
      await pumpParksPage(tester, home(), bloc: bloc);
      await tester.tap(find.text('United States'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Canada').last);
      await tester.pumpAndSettle();
      verify(() => bloc.add(ParksEvent.countryChosen(canada))).called(1);
    });

    testWidgets('a country without a flat map is a list that opens parks', (
      tester,
    ) async {
      final visited = <String>[];
      //  (tester) async {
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
        home(),
        bloc: parksBlocWith(
          ParksState.loaded(countries: countries, overview: overview),
        ),
        visited: visited,
      );
      expect(find.byType(ParkMap), findsNothing);
      final row = find.descendant(
        of: find.byType(ParkList),
        matching: find.text('Banff'),
      );
      expect(row, findsOneWidget);
      expect(find.text('AB'), findsNothing);

      await tester.tap(row);
      await tester.pumpAndSettle();
      expect(visited, ['/parks/ca-banff']);
    });
  });
}

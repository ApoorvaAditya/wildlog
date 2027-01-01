import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/features/stats/domain/entities/park_area.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/map_poster.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_badge.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_scene_painter.dart';
import 'package:wildlog/features/stats/presentation/widgets/stats_section.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../parks/helpers.dart';
import '../../parks/presentation/pages/parks_test_app.dart';
import '../../visits/helpers.dart';

/// Every area, with [visited] of its parks visited.
Map<ParkArea, ({int visited, int total})> _areas({int visited = 0}) => {
  for (final area in ParkArea.values) area: (visited: visited, total: 12),
};

/// The section as the home screen shows it: over the ground, in a screen
/// that scrolls.
Widget _section() => ContourBackdrop(
  child: Scaffold(
    body: SingleChildScrollView(
      child: StatsSection(
        onParkSelected: (_) {},
        overview: overviewOf({
          'zion': ParkStatus.completed,
          'yosemite': ParkStatus.needToGoBack,
        }),
      ),
    ),
  ),
);

void main() {
  final loaded = loadedOf({
    'zion': ParkStatus.completed,
    'yosemite': ParkStatus.needToGoBack,
  });

  Future<void> pump(WidgetTester tester, {VisitsState? visits}) =>
      pumpParksPage(
        tester,
        _section(),
        bloc: parksBlocWith(loaded),
        visits: visitsBlocWith(
          visits ??
              VisitsState.loaded(
                visits: [
                  fullVisit(),
                  visitOf(id: 2, park: 'yosemite', first: '2025-08-01'),
                ],
              ),
        ),
      );

  testWidgets('shows the totals, milestones and years', (tester) async {
    await pump(tester);
    expect(find.text('2 visits'), findsNothing);
    expect(find.bySemanticsLabel('2 visits'), findsOneWidget);
    expect(
      find.bySemanticsLabel('4 days in national parks since 2025'),
      findsOneWidget,
    );
    // The total, and the year the nights were in.
    expect(find.bySemanticsLabel('2 nights'), findsNWidgets(2));
    expect(find.bySemanticsLabel('1 hike recorded'), findsOneWidget);
    expect(find.bySemanticsLabel('5.0 miles hiked'), findsOneWidget);
    expect(find.bySemanticsLabel('1,476 feet climbed'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.bySemanticsLabel('First park, Earned'),
      200,
    );
    expect(find.bySemanticsLabel('First park, Earned'), findsOneWidget);
    expect(find.bySemanticsLabel('All 3 parks, 1 to go'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('2025'), 200);
    expect(find.text('2026'), findsOneWidget);
    // The years name their new parks.
    expect(find.text('Zion'), findsOneWidget);
    expect(find.text('Yosemite'), findsOneWidget);
    expect(find.bySemanticsLabel('1 new park'), findsNWidgets(2));
    expect(find.bySemanticsLabel('1 visit'), findsNWidgets(2));
  });

  testWidgets('says the years come with visits', (tester) async {
    await pump(tester, visits: const VisitsState.loaded(visits: []));
    await tester.scrollUntilVisible(
      find.text('Log a visit and its year shows here.'),
      200,
    );
    expect(find.bySemanticsLabel(RegExp('hike')), findsNothing);
  });

  testWidgets('waits for the visits', (tester) async {
    await pump(tester, visits: const VisitsState.loading());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
  });

  testWidgets('says when the visits could not be loaded', (tester) async {
    await pump(tester, visits: const VisitsState.error(VisitFailure.storage()));
    expect(
      find.text("Your visits couldn't be read or saved on this device."),
      findsOneWidget,
    );
  });

  testWidgets('the poster shows the insets as a picture, and lists parks that '
      'are on no map', (tester) async {
    await pumpParksPage(
      tester,
      SingleChildScrollView(
        child: MapPoster(
          overview: overviewOf().copyWith(
            catalog: catalogOf([...sampleParks, alaskaParks.first, guamPark]),
          ),
        ),
      ),
      bloc: parksBlocWith(loaded),
    );
    expect(find.text('Alaska'), findsOneWidget);
    expect(find.text('American Samoa'), findsOneWidget);
    expect(find.text('War in the Pacific'), findsOneWidget);
    expect(find.byType(ZoomableParkMap), findsNothing);
    expect(find.byType(AdaptiveIconButton), findsNothing);
    for (final ink in tester.widgetList<InkWell>(find.byType(InkWell))) {
      expect(ink.onTap, isNull);
    }
  });

  testWidgets('a country without a flat map lists its parks on the poster', (
    tester,
  ) async {
    final canada = countryOf('CA', 'Canada');
    await pumpParksPage(
      tester,
      MapPoster(
        overview: ParkOverview(
          catalog: ParkCatalog(
            country: canada,
            parks: catalogOf([
              parkOf(
                id: 'banff',
                name: 'Banff',
                country: canada,
                regions: const ['CA-AB'],
              ),
            ]).parks,
          ),
          progress: progressOf({'banff': ParkStatus.completed}),
        ),
      ),
      bloc: parksBlocWith(loaded),
    );
    expect(find.text('1 of 1 parks'), findsOneWidget);
    expect(find.text('Banff'), findsOneWidget);
    expect(find.byType(CustomPaint), findsWidgets);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpParksPage(
        tester,
        _section(),
        bloc: parksBlocWith(loaded),
        visits: visitsBlocWith(VisitsState.loaded(visits: [fullVisit()])),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }

  group('MilestoneBadge', () {
    testWidgets('names every kind', (tester) async {
      await pumpParksPage(
        tester,
        Builder(
          builder: (context) {
            final l10n = context.l10n;
            final names = [
              for (final m in Milestone.all(
                parksVisited: 0,
                parksCompleted: 0,
                parksTotal: 64,
                areas: _areas(),
                totals: VisitTotals.of(const []),
              ))
                MilestoneBadge.nameOf(l10n, m),
            ];
            return Text(names.join('|'));
          },
        ),
        bloc: parksBlocWith(loaded),
      );
      expect(
        find.text(
          [
            'First park',
            '10 parks',
            '25 parks',
            '50 parks',
            'Lower 48 complete',
            'Alaska complete',
            'Islands complete',
            'All 64 parks',
            'All 64 completed',
            '10 stamps',
            '25 stamps',
            '50 stamps',
            '10 magnets',
            '25 magnets',
            '30 nights',
            '100 nights',
          ].join('|'),
        ),
        findsOneWidget,
      );
    });
  });

  group('MilestoneScenePainter', () {
    List<Milestone> all({required bool isEarned}) => Milestone.all(
      parksVisited: isEarned ? 65 : 0,
      parksCompleted: isEarned ? 65 : 0,
      parksTotal: 65,
      areas: _areas(visited: isEarned ? 12 : 0),
      totals: VisitTotals.of([
        if (isEarned)
          for (var i = 0; i < 100; i++)
            visitOf(id: i, first: '2026-01-01', last: '2026-01-03').copyWith(
              souvenirs: const Souvenirs(passportStamp: true, magnet: true),
            ),
      ]),
    );

    test('there is more in the picture the higher the goal', () {
      expect(all(isEarned: false).map(MilestoneScenePainter.tierOf), [
        0, 1, 2, 3, // Parks.
        0, 0, 0, // Areas.
        4, 0, // Every park visited, then completed.
        0, 1, 2, // Stamps.
        0, 1, // Magnets.
        0, 1, // Nights.
      ]);
    });

    for (final isEarned in [true, false]) {
      testWidgets('paints every milestone, earned: $isEarned', (tester) async {
        final milestones = all(isEarned: isEarned);
        expect(milestones.map((m) => m.isEarned).toSet(), {isEarned});
        tester.view
          ..physicalSize = const Size(400, 2000)
          ..devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await pumpParksPage(
          tester,
          Wrap(
            children: [
              for (final milestone in milestones)
                SizedBox(
                  width: 120,
                  child: MilestoneBadge(milestone: milestone),
                ),
            ],
          ),
          bloc: parksBlocWith(loaded),
        );
        expect(tester.takeException(), isNull);
        expect(
          find.text(isEarned ? 'Earned' : '10 to go'),
          isEarned ? findsNWidgets(16) : findsNWidgets(3),
        );
      });
    }

    test('repaints for another milestone or theme', () {
      final [first, second, ...] = all(isEarned: false);
      final dark = AppTheme.dark().colorScheme;
      final painter = MilestoneScenePainter(milestone: first, scheme: dark);
      expect(
        painter.shouldRepaint(
          MilestoneScenePainter(milestone: first, scheme: dark),
        ),
        isFalse,
      );
      expect(
        painter.shouldRepaint(
          MilestoneScenePainter(milestone: second, scheme: dark),
        ),
        isTrue,
      );
      expect(
        painter.shouldRepaint(
          MilestoneScenePainter(
            milestone: first,
            scheme: AppTheme.light().colorScheme,
          ),
        ),
        isTrue,
      );
    });
  });

  group('DistanceUnits', () {
    test('goes by the region, then by the parks country', () {
      expect(
        DistanceUnits.of(const Locale('en', 'US'), 'CA'),
        DistanceUnits.imperial,
      );
      expect(
        DistanceUnits.of(const Locale('en', 'CA'), 'US'),
        DistanceUnits.metric,
      );
      expect(
        DistanceUnits.of(const Locale('es'), 'US'),
        DistanceUnits.imperial,
      );
      expect(DistanceUnits.of(const Locale('es'), 'MX'), DistanceUnits.metric);
    });

    test('converts meters', () {
      expect(DistanceUnits.imperial.distance(1609.344), 1);
      expect(DistanceUnits.metric.distance(2500), 2.5);
      expect(DistanceUnits.imperial.climb(304.8), 1000);
      expect(DistanceUnits.metric.climb(450.4), 450);
    });

    testWidgets('labels in metric', (tester) async {
      await pumpParksPage(
        tester,
        Builder(
          builder: (context) => Text(
            '${DistanceUnits.metric.distanceLabel(context.l10n)}|'
            '${DistanceUnits.metric.climbLabel(context.l10n)}',
          ),
        ),
        bloc: parksBlocWith(loaded),
      );
      expect(find.text('km hiked|meters climbed'), findsOneWidget);
    });
  });
}

import 'package:app_share/app_share.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/widgets/zoomable_park_map.dart';
import 'package:wildlog/features/stats/domain/entities/milestone.dart';
import 'package:wildlog/features/stats/domain/entities/visit_totals.dart';
import 'package:wildlog/features/stats/presentation/widgets/distance_units.dart';
import 'package:wildlog/features/stats/presentation/widgets/map_poster.dart';
import 'package:wildlog/features/stats/presentation/widgets/milestone_badge.dart';
import 'package:wildlog/features/stats/presentation/widgets/stats_section.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../helpers/fake_share.dart';
import '../../parks/helpers.dart';
import '../../parks/presentation/pages/parks_test_app.dart';
import '../../visits/helpers.dart';

/// The section as the home screen shows it: over the ground, in a screen
/// that scrolls.
Widget _section(FakeShareService share) => ContourBackdrop(
  child: Scaffold(
    body: SingleChildScrollView(
      child: StatsSection(
        overview: overviewOf({
          'zion': ParkStatus.completed,
          'yosemite': ParkStatus.needToGoBack,
        }),
        share: share,
      ),
    ),
  ),
);

/// Taps Share map and waits, on the real clock, until the picture reaches
/// [share], since drawing and encoding it is real work.
Future<void> _share(WidgetTester tester, FakeShareService share) async {
  await tester.ensureVisible(find.text('Share map'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Share map'));
  for (var i = 0; i < 40 && share.images.isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
  await tester.pump();
}

void main() {
  late FakeShareService share;
  setUp(() => share = FakeShareService());

  final loaded = loadedOf({
    'zion': ParkStatus.completed,
    'yosemite': ParkStatus.needToGoBack,
  });

  Future<void> pump(WidgetTester tester, {VisitsState? visits}) =>
      pumpParksPage(
        tester,
        _section(share),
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
    expect(find.bySemanticsLabel('4 days in parks'), findsOneWidget);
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
    // The years name their new parks; the poster below does not.
    expect(find.text('Zion'), findsOneWidget);
    expect(find.text('Yosemite'), findsOneWidget);
    expect(find.text('1 new park'), findsNWidgets(2));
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

  testWidgets('shares the map as a picture with its text', (tester) async {
    await pump(tester);
    await tester.scrollUntilVisible(find.text('Share map'), 200);
    await _share(tester, share);
    final image = share.images.single;
    expect(image.fileName, 'wildlog-map.png');
    expect(image.png.take(8), ShareImage.pngSignature);
    expect(
      image.text.map((t) => t.text),
      const Some('2 of 3 parks, logged with Wildlog'),
    );
    expect(find.text("Sharing isn't available here."), findsNothing);
  });

  testWidgets('says when the map could not be shared', (tester) async {
    share.result = left(const ShareFailure.unavailable());
    await pump(tester);
    await tester.scrollUntilVisible(find.text('Share map'), 200);
    await _share(tester, share);
    expect(find.text("Sharing isn't available here."), findsOneWidget);
  });

  testWidgets('shares nothing once the screen is gone', (tester) async {
    await pump(tester);
    await tester.scrollUntilVisible(find.text('Share map'), 200);
    final button = tester.widget<AdaptiveButton>(
      find.widgetWithText(AdaptiveButton, 'Share map'),
    );
    await tester.pumpWidget(const SizedBox());
    button.onPressed?.call();
    await tester.pump();
    expect(share.images, isEmpty);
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
        _section(share),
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

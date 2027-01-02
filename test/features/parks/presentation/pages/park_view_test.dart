import 'package:app_core/app_core.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_description.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_photo.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_photo_header.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_visit_trail.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../ranking/helpers.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';
import 'photo_bundle.dart';

/// What a screen reader is told of the place of the status named [label].
SemanticsNode _radio(WidgetTester tester, String label) =>
    tester.getSemantics(find.text(label));

void main() {
  final loaded = loadedOf({'zion': ParkStatus.mostlyComplete});

  setUpAll(() => registerFallbackValue(const ParksEvent.started()));

  testWidgets('shows the park and its status', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
    );
    expect(find.text('Zion'), findsOneWidget);
    expect(find.text('UT'), findsOneWidget);
    expect(find.text('Established 1919'), findsOneWidget);
    expect(find.text('Best months: Apr, Oct'), findsOneWidget);
    expect(find.text('Your status'), findsOneWidget);
    expect(_radio(tester, 'Mostly complete'), isSemantics(isChecked: true));
    expect(_radio(tester, 'Completed'), isSemantics(isChecked: false));
  });

  testWidgets('a park with no best months leaves them out', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'american-samoa'),
      bloc: parksBlocWith(loaded),
    );
    expect(find.textContaining('Best months'), findsNothing);
  });

  testWidgets('choosing a status sets it', (tester) async {
    final bloc = parksBlocWith(loaded);
    await pumpParksPage(tester, const ParkView(parkId: 'zion'), bloc: bloc);
    await tester.ensureVisible(find.text('Completed'));
    await tester.tap(find.text('Completed'));
    await tester.ensureVisible(find.text('Not visited'));
    await tester.tap(find.text('Not visited'));
    for (final status in [ParkStatus.completed, ParkStatus.notVisited]) {
      verify(
        () => bloc.add(
          ParksEvent.statusChanged(parkId: parkIdOf('zion'), status: status),
        ),
      ).called(1);
    }
  });

  testWidgets('a park with a visit is not offered Not visited, and has facts', (
    tester,
  ) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(
        loadedOf({
          'zion': ParkStatus.mostlyComplete,
          'yosemite': ParkStatus.completed,
        }),
      ),
      visits: visitsBlocWith(VisitsState.loaded(visits: [visitOf()])),
      ranking: rankingBlocWith(rankedOf(['yosemite', 'zion'])),
    );
    expect(find.text('Not visited'), findsNothing);
    for (final (label, value) in [
      ('Rank', '2'),
      ('Visitation no.', '1'),
      ('Visits', '1'),
      ('Days', '1'),
    ]) {
      expect(
        tester.getSemantics(find.text(label)),
        isSemantics(label: '$value\n$label'),
      );
    }
  });

  testWidgets('a visited park without a logged visit has only a rank', (
    tester,
  ) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
    );
    expect(find.text('Rank'), findsOneWidget);
    expect(find.text('Visitation no.'), findsNothing);
    expect(find.text('Not visited'), findsOneWidget);
  });

  testWidgets('without a ranking the other facts are still there', (
    tester,
  ) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
      visits: visitsBlocWith(VisitsState.loaded(visits: [visitOf()])),
      ranking: rankingBlocWith(
        const RankingState.error(RankingFailure.storage()),
      ),
    );
    expect(find.text('Rank'), findsNothing);
    expect(find.text('Visitation no.'), findsOneWidget);
  });

  testWidgets('while the visits load there are no facts', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
      visits: visitsBlocWith(const VisitsState.loading()),
    );
    expect(find.text('Rank'), findsNothing);
    expect(find.text('Visitation no.'), findsNothing);
    expect(find.text('Your status'), findsOneWidget);
  });

  testWidgets('a park not visited yet has no facts', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loadedOf()),
    );
    expect(find.text('Rank'), findsNothing);
    expect(find.text('Visitation no.'), findsNothing);
  });

  group('photo and description', () {
    setUp(() {
      imageCache
        ..clear()
        ..clearLiveImages();
    });

    Park parkWith({required bool isTopDark}) => parkOf().copyWith(
      description: ParkDescription.create(
        List.filled(60, 'Red cliffs over a narrow canyon.').join(' '),
      ).toOption(),
      photo: ParkPhoto.create(
        credit: 'NPS / Jane Doe',
        alt: 'Cliffs at sunset',
        isTopDark: isTopDark,
      ).toOption(),
    );
    ParksState stateWith(Park park) => ParksState.loaded(
      countries: NonEmptyList.fromList([unitedStates])
          .getOrElse(() => fail('no country')),
      overview: ParkOverview(
        catalog: catalogOf([park]),
        progress: progressOf(const {}),
      ),
    );

    Future<void> open(
      WidgetTester tester, {
      required bool hasFile,
      bool isTopDark = false,
      ThemeData? theme,
      TextDirection direction = TextDirection.ltr,
    }) async {
      await pumpParksPage(
        tester,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => DefaultAssetBundle(
                  bundle: PhotoBundle(hasFile: hasFile),
                  child: Directionality(
                    textDirection: direction,
                    child: const ParkView(parkId: 'zion'),
                  ),
                ),
              ),
            ),
            child: const Text('open'),
          ),
        ),
        bloc: parksBlocWith(stateWith(parkWith(isTopDark: isTopDark))),
        theme: theme,
      );
      await tester.tap(find.text('open'));
      await tester.pumpAndSettle();
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 100)),
      );
      await tester.pumpAndSettle();
    }

    double barOpacity(WidgetTester tester) => tester
        .widget<ColoredBox>(
          find.descendant(
            of: find.byType(AppBar),
            matching: find.byType(ColoredBox),
          ),
        )
        .color
        .a;

    double photoOpacity(WidgetTester tester) => tester
        .widget<Opacity>(
          find.ancestor(
            of: find.byType(ParkPhotoHeader),
            matching: find.byType(Opacity),
          ),
        )
        .opacity;

    for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
      testWidgets('shows them, credit and all (${platform.name})', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        // A bar 40 high, at three pixels to one.
        tester.view
          ..padding = const FakeViewPadding(top: 120)
          ..viewPadding = const FakeViewPadding(top: 120);
        addTearDown(tester.view.reset);
        await open(
          tester,
          hasFile: true,
          theme: AppTheme.dark().copyWith(platform: platform),
        );
        expect(find.byType(ParkPhotoHeader), findsOneWidget);
        expect(find.bySemanticsLabel('Cliffs at sunset'), findsOneWidget);
        expect(find.textContaining('Red cliffs'), findsOneWidget);
        expect(find.text('Photo: NPS / Jane Doe'), findsOneWidget);
        expect(find.byType(BackButton), findsOneWidget);
        expect(barOpacity(tester), 0);
        expect(photoOpacity(tester), 1);
        // It goes on behind the status bar.
        expect(tester.getTopLeft(find.byType(ParkPhotoHeader)), Offset.zero);
        final picture = tester.getRect(
          find.bySemanticsLabel('Cliffs at sunset'),
        );
        final height = ParkPhotoHeader.heightFor(
          tester.view.physicalSize.width / 3,
        );
        expect(picture.top, 0);
        expect(picture.height, closeTo(40 + height, 0.01));
        expect(
          find.byWidgetPredicate(
            (w) => w is CustomPaint && w.painter is DrawnOutPicturePainter,
          ),
          findsOneWidget,
        );
        // The credit is the last thing on the page.
        expect(
          tester.getTopLeft(find.text('Photo: NPS / Jane Doe')).dy,
          greaterThan(tester.getBottomLeft(find.byType(ParkVisitTrail)).dy),
        );

        // The picture gives way to the bar bit by bit.
        final position = tester
            .state<ScrollableState>(find.byType(Scrollable).first)
            .position;
        final end = height - kToolbarHeight;
        position.jumpTo(end - 56);
        await tester.pump();
        expect(barOpacity(tester), closeTo(0.5, 0.01));
        expect(photoOpacity(tester), closeTo(0.5, 0.01));

        // Once it has gone, the bar covers what scrolls under it.
        position.jumpTo(end);
        await tester.pump();
        expect(barOpacity(tester), 1);
        semantics.dispose();
      });
    }

    for (final isTopDark in [true, false]) {
      testWidgets('status bar icons show on the picture, dark: $isTopDark', (
        tester,
      ) async {
        tester.view.padding = const FakeViewPadding(top: 120);
        addTearDown(tester.view.reset);
        await open(
          tester,
          hasFile: true,
          // The other way round than the theme, which has them on the bar.
          theme: isTopDark ? AppTheme.light() : AppTheme.dark(),
          isTopDark: isTopDark,
        );
        Brightness? under() => SystemChrome.latestStyle?.statusBarBrightness;
        expect(under(), isTopDark ? Brightness.dark : Brightness.light);

        tester
            .state<ScrollableState>(find.byType(Scrollable).first)
            .position
            .jumpTo(400);
        await tester.pumpAndSettle();
        expect(under(), isTopDark ? Brightness.light : Brightness.dark);
      });
    }

    for (final direction in TextDirection.values) {
      testWidgets('fits 360 wide at twice the text size (${direction.name})', (
        tester,
      ) async {
        tester.view
          ..physicalSize = const Size(360, 780)
          ..devicePixelRatio = 1;
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await open(tester, hasFile: true, direction: direction);
        for (var i = 0; i < 12; i++) {
          await tester.drag(find.byType(ListView), const Offset(0, -400));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull);
        }
        expect(find.text('Your visits'), findsOneWidget);
      });
    }

    testWidgets('a missing file leaves the page without a picture', (
      tester,
    ) async {
      await open(tester, hasFile: false);
      expect(find.byType(ParkPhotoHeader), findsNothing);
      expect(find.textContaining('Photo:'), findsNothing);
      expect(find.textContaining('Red cliffs'), findsOneWidget);
      expect(find.byType(BackButton), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('an unknown or invalid park id is not found', (tester) async {
    for (final id in ['acadia', 'Not A Park']) {
      await pumpParksPage(
        tester,
        ParkView(parkId: id),
        bloc: parksBlocWith(loaded),
      );
      expect(find.text("This park isn't in Wildlog."), findsOneWidget);
    }
  });

  testWidgets('shows loading and errors', (tester) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(const ParksState.initial()),
    );
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);

    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(const ParksState.error(ParkFailure.storage())),
    );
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
        const ParkView(parkId: 'zion'),
        bloc: parksBlocWith(loaded),
        theme: theme,
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }

  group('visits', () {
    testWidgets('with none, says so and offers to log one', (tester) async {
      final visited = <String>[];
      await pumpParksPage(
        tester,
        const ParkView(parkId: 'zion'),
        bloc: parksBlocWith(loaded),
        visited: visited,
      );
      await tester.scrollUntilVisible(find.text('Log a visit'), 100);
      await tester.ensureVisible(find.text('Log a visit'));
      await tester.pumpAndSettle();
      expect(find.text('Your visits'), findsOneWidget);
      expect(find.text('No visits logged yet.'), findsOneWidget);
      await tester.tap(find.text('Log a visit'));
      await tester.pumpAndSettle();
      expect(visited, ['/parks/zion/visits/new']);
    });

    testWidgets("lists this park's visits, newest first, and opens one", (
      tester,
    ) async {
      final visited = <String>[];
      final trip = visitOf(
        first: '2026-04-10',
        last: '2026-04-12',
        companions: ['Sam', 'Lee'],
      );
      await pumpParksPage(
        tester,
        const ParkView(parkId: 'zion'),
        bloc: parksBlocWith(loaded),
        visits: visitsBlocWith(
          VisitsState.loaded(
            visits: [
              trip,
              visitOf(id: 2, first: '2019-07-04'),
              visitOf(id: 3, park: 'yosemite'),
            ],
          ),
        ),
        visited: visited,
      );
      await tester.scrollUntilVisible(find.text('Log a visit'), 100);
      await tester.ensureVisible(find.text('Log a visit'));
      await tester.pumpAndSettle();
      expect(find.text('Apr 10 – 12'), findsOneWidget);
      expect(find.text('With Sam, Lee'), findsOneWidget);
      expect(find.text('Jul 4'), findsOneWidget);
      expect(find.text('Dec 1'), findsNothing);
      expect(find.text('No visits logged yet.'), findsNothing);
      await tester.ensureVisible(find.text('Jul 4'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Jul 4'));
      await tester.pumpAndSettle();
      expect(visited, ['/parks/zion/visits/${idOf(2).value}']);
    });

    testWidgets('a failed save is told', (tester) async {
      await pumpParksPage(
        tester,
        const ParkView(parkId: 'zion'),
        bloc: parksBlocWith(loaded),
        visits: visitsBlocWith(
          const VisitsState.loaded(visits: []),
          stream: Stream.fromIterable(const [
            VisitsState.loading(),
            VisitsState.loaded(
              visits: [],
              failure: Some(VisitFailure.corruptedData()),
            ),
          ]),
        ),
      );
      await tester.pump();
      expect(find.text("Your saved visits couldn't be read."), findsOneWidget);
    });
  });
}

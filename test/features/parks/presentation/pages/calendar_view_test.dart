import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/adaptive_pop_up_button.dart';
import 'package:wildlog/design_system/field_segmented_control.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/calendar/presentation/widgets/month_card.dart';
import 'package:wildlog/features/calendar/presentation/widgets/week_row.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_overview.dart';
import 'package:wildlog/features/parks/domain/entities/park_progress.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/calendar_view.dart';
import 'package:wildlog/features/visits/domain/entities/visit.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

/// The bars with the name of a park, whole or broken in two lines.
Finder _bar(String name) =>
    find.descendant(of: find.byType(WeekRow), matching: find.text(name));

/// Six parks, more than a day has bars for.
final List<Park> _manyParks = [
  for (final id in ['a', 'b', 'c', 'd', 'e', 'f'])
    parkOf(id: 'park-$id', name: 'Park $id', npsCode: 'npk$id'),
];

const _phone = Size(390, 844);

Future<void> _pump(
  WidgetTester tester, {
  List<Visit> visits = const [],
  ParksState? parks,
  VisitsBloc? visitsBloc,
  List<String>? visited,
  ThemeData? theme,
  Size size = _phone,
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
  String today = '2027-01-15',
}) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  return pumpParksPage(
    tester,
    Directionality(
      textDirection: direction,
      child: CalendarView(clock: FakeClock(dayOf(today).local)),
    ),
    bloc: parksBlocWith(parks ?? loadedOf()),
    visits: visitsBloc ?? visitsBlocWith(VisitsState.loaded(visits: visits)),
    visited: visited,
    theme: theme,
  );
}

/// Taps the number of the day [finder] finds, above any bars: the day
/// itself.
Future<void> _tapDay(WidgetTester tester, Finder finder) =>
    tester.tapAt(tester.getRect(finder).topCenter + const Offset(0, 8));

/// A loaded state with just [parks].
ParksState _loaded(List<Park> parks) => ParksState.loaded(
  countries: NonEmptyList.fromList([unitedStates])
      .getOrElse(() => fail('no country')),
  overview: ParkOverview(
    catalog: catalogOf(parks),
    progress: ParkProgress.empty,
  ),
);

/// The day whose screen reader label is `label`.
Finder _day(String label) => find.bySemanticsLabel(label);

void main() {
  for (final (name, state) in [
    ('before loading starts', const ParksState.initial()),
    ('while the parks load', const ParksState.loading()),
  ]) {
    testWidgets('shows a spinner $name', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, parks: state);

      expect(_day('Loading'), findsOneWidget);
      expect(find.byType(MonthCard), findsNothing);
      semantics.dispose();
    });
  }

  testWidgets('shows that the parks could not be read', (tester) async {
    await _pump(
      tester,
      parks: const ParksState.error(ParkFailure.catalogUnavailable()),
    );

    expect(
      find.text("Wildlog couldn't read its list of parks."),
      findsOneWidget,
    );
  });

  for (final (name, state) in [
    ('before loading starts', const VisitsState.initial()),
    ('while the visits load', const VisitsState.loading()),
  ]) {
    testWidgets('waits for the visits $name', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, visitsBloc: visitsBlocWith(state));

      expect(_day('Loading'), findsOneWidget);
      expect(find.byType(MonthCard), findsNothing);
      semantics.dispose();
    });
  }

  testWidgets('offers to read the visits again', (tester) async {
    final bloc = visitsBlocWith(
      const VisitsState.error(VisitFailure.storage()),
    );
    await _pump(tester, visitsBloc: bloc);

    await tester.tap(find.widgetWithText(AdaptiveButton, 'Try again'));

    verify(() => bloc.add(const VisitsEvent.started())).called(1);
  });

  testWidgets('shows this year from January, and says when it is empty', (
    tester,
  ) async {
    await _pump(tester);

    // One year is nothing to choose from.
    expect(find.text('2027'), findsNothing);
    expect(find.text('No visits logged in 2027.'), findsOneWidget);
    expect(find.text('January 2027'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('December 2027'),
      400,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('December 2027'), findsOneWidget);
  });

  testWidgets('leaves out the months before the first visit', (tester) async {
    await _pump(
      tester,
      size: const Size(390, 6000),
      visits: [visitOf(first: '2027-05-10')],
    );

    expect(find.text('January 2027'), findsNothing);
    expect(find.text('April 2027'), findsNothing);
    expect(find.text('May 2027'), findsOneWidget);
    expect(find.byType(MonthCard), findsNWidgets(8));
  });

  for (final (width, columns) in [(390.0, 1), (800.0, 2), (1100.0, 3)]) {
    testWidgets('keeps May to December in order in $columns columns', (
      tester,
    ) async {
      await _pump(
        tester,
        size: Size(width, 6000),
        visits: [visitOf(first: '2027-05-10')],
      );

      final titles = [
        for (final month in [
          'May',
          'June',
          'July',
          'August',
          'September',
          'October',
          'November',
          'December',
        ])
          tester.getTopLeft(find.text('$month 2027')),
      ];
      // Every card sits in its row and after the card before it.
      for (final (i, corner) in titles.indexed) {
        final rowStart = titles[(i ~/ columns) * columns];
        expect(corner.dy, rowStart.dy);
        if (i % columns > 0) expect(corner.dx, greaterThan(rowStart.dx));
      }
      expect(find.byType(MonthCard), findsNWidgets(8));
    });
  }

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    testWidgets('changes the year (${platform.name})', (tester) async {
      await _pump(
        tester,
        theme: ThemeData(platform: platform),
        visits: [visitOf(first: '2026-01-05')],
      );
      expect(_bar('Zion'), findsNothing);

      await tester.tap(find.text('2026'));
      await tester.pumpAndSettle();

      expect(find.text('January 2026'), findsOneWidget);
      expect(_bar('Zion'), findsOneWidget);
    });
  }

  testWidgets('the years share the width of the screen', (tester) async {
    await _pump(
      tester,
      visits: [
        for (var i = 1; i <= 3; i++) visitOf(first: '202${i + 2}-01-05'),
      ],
    );

    final control = find.byType(FieldSegmentedControl<int>);
    expect(tester.getSize(control).width, _phone.width - 32);
    final segments = [
      for (final year in ['2023', '2024', '2025', '2027'])
        tester.getCenter(find.text(year)).dx,
    ];
    expect(segments[1] - segments[0], moreOrLessEquals(358 / 4, epsilon: 1));
  });

  testWidgets('many years are in a menu', (tester) async {
    await _pump(
      tester,
      visits: [
        for (var i = 1; i <= 4; i++) visitOf(first: '202${i + 1}-01-05'),
      ],
    );

    await tester.tap(find.byType(AdaptivePopUpButton<int>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('2023').last);
    await tester.pumpAndSettle();

    expect(find.text('January 2023'), findsOneWidget);
  });

  testWidgets('a visit is one bar across its days, named again after a break', (
    tester,
  ) async {
    // Saturday to Monday.
    await _pump(
      tester,
      visits: [visitOf(first: '2027-01-09', last: '2027-01-11')],
    );

    expect(_bar('Zion'), findsNWidgets(2));
  });

  testWidgets('tapping a bar opens its park', (tester) async {
    final visited = <String>[];
    await _pump(
      tester,
      visits: [
        visitOf(first: '2027-01-05', last: '2027-01-07'),
        visitOf(id: 2, park: 'yosemite', first: '2027-01-06'),
      ],
      visited: visited,
    );

    await tester.tap(_bar('Zion'));
    await tester.pumpAndSettle();

    expect(visited, ['/parks/zion']);
  });

  testWidgets('a long name takes two lines', (tester) async {
    await _pump(
      tester,
      parks: _loaded([
        parkOf(id: 'blca', name: 'Black Canyon of the Gunnison'),
      ]),
      visits: [visitOf(park: 'blca', first: '2027-01-05')],
    );

    expect(_bar('Black'), findsOneWidget);
    expect(_bar('Canyon of the Gunnison'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final direction in TextDirection.values) {
    testWidgets('bars run with the days (${direction.name})', (tester) async {
      final semantics = tester.ensureSemantics();
      // Friday to Tuesday, a flat end on each side of the break.
      await _pump(
        tester,
        direction: direction,
        visits: [visitOf(first: '2027-01-08', last: '2027-01-12')],
      );

      final friday = tester.getSemantics(_day('Friday, January 8, 2027: Zion'));
      final name = tester.getRect(_bar('Zion').first);
      final rightToLeft = direction == TextDirection.rtl;
      expect(
        name.center.dx > _phone.width / 2,
        !rightToLeft,
        reason: '$name beside ${friday.rect}',
      );
      semantics.dispose();
    });
  }

  testWidgets('the week starts on Sunday in the US', (tester) async {
    await _pump(tester);

    final row = find.descendant(
      of: find.byType(MonthCard).first,
      matching: find.byType(Row),
    );
    expect(
      [
        for (final text in tester.widgetList<Text>(
          find.descendant(of: row.first, matching: find.byType(Text)),
        ))
          text.data,
      ],
      ['S', 'M', 'T', 'W', 'T', 'F', 'S'],
    );
  });

  testWidgets('tapping a day with one park opens it', (tester) async {
    final semantics = tester.ensureSemantics();
    final visited = <String>[];
    await _pump(
      tester,
      visits: [visitOf(first: '2027-01-05', last: '2027-01-06')],
      visited: visited,
    );

    await tester.tap(_day('Wednesday, January 6, 2027: Zion'));
    await tester.pumpAndSettle();

    expect(visited, ['/parks/zion']);
    semantics.dispose();
  });

  testWidgets('a day with several parks asks which one', (tester) async {
    final semantics = tester.ensureSemantics();
    final visited = <String>[];
    await _pump(
      tester,
      visits: [
        visitOf(first: '2027-01-05'),
        visitOf(id: 2, park: 'yosemite', first: '2027-01-05'),
      ],
      visited: visited,
    );
    final day = _day('Tuesday, January 5, 2027: Yosemite, Zion');

    // Closed without a choice.
    await _tapDay(tester, day);
    await tester.pumpAndSettle();
    expect(find.text('Tuesday, January 5, 2027'), findsOneWidget);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(visited, isEmpty);

    await _tapDay(tester, day);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(GroupedRow, 'Yosemite'));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/yosemite']);
    semantics.dispose();
  });

  testWidgets('a screen reader can open a day', (tester) async {
    final semantics = tester.ensureSemantics();
    final visited = <String>[];
    await _pump(
      tester,
      visits: [visitOf(first: '2027-01-05')],
      visited: visited,
    );
    const label = 'Tuesday, January 5, 2027: Zion';

    expect(
      tester.getSemantics(_day(label)),
      isSemantics(label: label, isButton: true, hasTapAction: true),
    );
    tester.semantics.tap(find.semantics.byLabel(label));
    await tester.pumpAndSettle();

    expect(visited, ['/parks/zion']);
    semantics.dispose();
  });

  testWidgets('names today, and months without visits', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester);

    expect(_day('Today, Friday, January 15, 2027'), findsOneWidget);
    expect(_day('January 2027, no visits'), findsOneWidget);
    // Other empty days are left out.
    expect(find.bySemanticsLabel(RegExp('January 14')), findsNothing);
    semantics.dispose();
  });

  testWidgets('names today with its parks', (tester) async {
    final semantics = tester.ensureSemantics();
    await _pump(tester, visits: [visitOf(first: '2027-01-15')]);

    expect(_day('Today, Friday, January 15, 2027: Zion'), findsOneWidget);
    expect(_day('January 2027'), findsOneWidget);
    semantics.dispose();
  });

  for (final (count, more) in [(3, null), (6, '+3')]) {
    testWidgets('a day with $count parks counts those without a bar', (
      tester,
    ) async {
      await _pump(
        tester,
        parks: _loaded(_manyParks),
        visits: [
          for (final (i, park) in _manyParks.take(count).indexed)
            visitOf(id: i + 1, park: park.id.value, first: '2027-01-05'),
        ],
      );

      expect(
        find.descendant(
          of: find.byType(MonthCard),
          matching: find.textContaining('+'),
        ),
        more == null ? findsNothing : findsOneWidget,
      );
      if (more != null) expect(find.text(more), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  for (final (width, columns) in [(390.0, 1), (800.0, 2), (1920.0, 4)]) {
    testWidgets('puts $columns months beside each other at $width', (
      tester,
    ) async {
      await _pump(tester, size: Size(width, 900));

      final top = tester.getTopLeft(find.byType(MonthCard).first).dy;
      expect(
        tester
            .widgetList(find.byType(MonthCard))
            .indexed
            .where(
              (card) =>
                  tester.getTopLeft(find.byType(MonthCard).at(card.$1)).dy ==
                  top,
            ),
        hasLength(columns),
      );
    });
  }

  for (final (width, least) in [(360.0, 44.0), (390.0, 48.0), (800.0, 48.0)]) {
    testWidgets('a day is big enough to tap at $width', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(
        tester,
        size: Size(width, 844),
        visits: [visitOf(first: '2027-01-05')],
      );

      final size = tester
          .getSemantics(_day('Tuesday, January 5, 2027: Zion'))
          .rect
          .size;
      expect(size.width, greaterThanOrEqualTo(least));
      expect(size.height, greaterThanOrEqualTo(48));
      semantics.dispose();
    });
  }

  for (final direction in TextDirection.values) {
    for (final width in [320.0, 390.0]) {
      testWidgets('fits 2x text at $width (${direction.name})', (tester) async {
        await _pump(
          tester,
          size: Size(width, 720),
          scale: 2,
          direction: direction,
          visits: [
            visitOf(first: '2027-01-05'),
            visitOf(id: 2, park: 'yosemite', first: '2027-01-05'),
          ],
        );
        expect(tester.takeException(), isNull);

        await tester.scrollUntilVisible(
          find.text('December 2027'),
          500,
          scrollable: find.byType(Scrollable).first,
        );
        expect(tester.takeException(), isNull);
      });
    }
  }

  /// Opens the sheet of a day spent in six parks.
  Future<void> openSheet(
    WidgetTester tester, {
    ThemeData? theme,
    Size size = _phone,
    double scale = 1,
    TextDirection direction = TextDirection.ltr,
  }) async {
    await _pump(
      tester,
      theme: theme,
      size: size,
      scale: scale,
      direction: direction,
      parks: _loaded(_manyParks),
      visits: [
        for (final (i, park) in _manyParks.indexed)
          visitOf(id: i + 1, park: park.id.value, first: '2027-01-05'),
      ],
    );
    final day = find.bySemanticsLabel(RegExp('January 5, 2027: '));
    await tester.scrollUntilVisible(
      day,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(day);
    await tester.pumpAndSettle();
    await _tapDay(tester, day);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsOneWidget);
  }

  for (final direction in TextDirection.values) {
    testWidgets('the day sheet fits 2x text (${direction.name})', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await openSheet(
        tester,
        size: const Size(320, 640),
        scale: 2,
        direction: direction,
      );

      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.widgetWithText(GroupedRow, 'Park f'),
        100,
        scrollable: find.byType(Scrollable).last,
      );
      expect(tester.takeException(), isNull);
      semantics.dispose();
    });
  }

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('the day sheet meets accessibility guidelines ($name)', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await openSheet(tester, theme: theme);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });

    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(
        tester,
        theme: theme,
        visits: [visitOf(first: '2027-01-05', last: '2027-01-15')],
      );

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}

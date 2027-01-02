import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_core/testing.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/design_system/app_icon.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/ranking_view.dart';
import 'package:wildlog/features/ranking/application/change_ranking.dart';
import 'package:wildlog/features/ranking/application/get_rankings.dart';
import 'package:wildlog/features/ranking/data/datasources/ranking_local_data_source_impl.dart';
import 'package:wildlog/features/ranking/data/repositories/ranking_repository_impl.dart';
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../ranking/helpers.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

class _MockLogger extends Mock implements AppLogger;

class _MockGet extends Mock implements GetRankings;

class _MockChange extends Mock implements ChangeRanking;

Widget _page(RankingBloc ranking) =>
    BlocProvider<RankingBloc>.value(value: ranking, child: const RankingView());

RankingEvent _moved(String id, String? before, List<String> shown) =>
    RankingEvent.changed(country: us, change: movedOf(id, before, shown));

const _all = ['zion', 'yosemite', 'american-samoa'];

void main() {
  /// Every sample park visited.
  final loaded = loadedOf({for (final id in _all) id: ParkStatus.completed});

  setUpAll(() {
    registerFallbackValue(const RankingEvent.started());
    registerFallbackValue(const NoParams());
    registerFallbackValue(
      ChangeRankingParams(country: us, change: movedOf('zion', null, _all)),
    );
  });

  Future<MockRankingBloc> pump(
    WidgetTester tester, {
    RankingState? state,
    List<String>? visited,
    ThemeData? theme,
    TextDirection? direction,
    ParksState? parks,
    VisitsBloc? visits,
  }) async {
    final ranking = rankingBlocWith(state ?? rankedOf(['zion', 'yosemite']));
    final page = _page(ranking);
    await pumpParksPage(
      tester,
      direction == null
          ? page
          : Directionality(textDirection: direction, child: page),
      bloc: parksBlocWith(parks ?? loaded),
      visits: visits,
      visited: visited,
      theme: theme,
    );
    return ranking;
  }

  Future<void> unlock(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Unlock to change the order'));
    await tester.pumpAndSettle();
  }

  double top(WidgetTester tester, String text) =>
      tester.getTopLeft(find.text(text)).dy;

  for (final (name, state) in [
    ('before loading starts', const ParksState.initial()),
    ('while loading', const ParksState.loading()),
  ]) {
    testWidgets('shows a spinner for the parks $name', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpParksPage(
        tester,
        _page(rankingBlocWith(rankedOf())),
        bloc: parksBlocWith(state),
      );

      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      expect(find.text('Zion'), findsNothing);
      semantics.dispose();
    });
  }

  for (final (name, state) in [
    ('before loading starts', const RankingState.initial()),
    ('while loading', const RankingState.loading()),
  ]) {
    testWidgets('shows a spinner for the ranking $name', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, state: state);

      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      expect(find.text('Zion'), findsNothing);
      semantics.dispose();
    });
  }

  for (final (name, state) in [
    ('before loading starts', const VisitsState.initial()),
    ('while loading', const VisitsState.loading()),
  ]) {
    testWidgets('shows a spinner for the visits $name', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, visits: visitsBlocWith(state));

      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      expect(find.text('Zion'), findsNothing);
      semantics.dispose();
    });
  }

  testWidgets('shows the visited parks, the ranked ones first', (tester) async {
    await pump(tester, state: rankedOf(['zion', 'american-samoa']));

    expect(find.text('Your ranking'), findsOneWidget);
    expect(find.text('UT ·\u{a0} Completed'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(top(tester, 'Zion'), lessThan(top(tester, 'American Samoa')));
    expect(top(tester, 'American Samoa'), lessThan(top(tester, 'Yosemite')));
  });

  testWidgets('the order is locked until the lock is opened', (tester) async {
    final semantics = tester.ensureSemantics();
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'yosemite', 'american-samoa']),
    );
    final handles = find.byIcon(AppIcons.dragHandle.material);
    final row = find.semantics.byLabel(RegExp('Yosemite\nCA'));
    Iterable<int>? moves() =>
        row.evaluate().single.getSemanticsData().customSemanticsActionIds;
    expect(find.text('3'), findsOneWidget);
    expect(handles, findsNothing);
    expect(moves(), anyOf(isNull, isEmpty));
    await tester.timedDrag(
      find.text('Zion'),
      const Offset(0, 200),
      const Duration(seconds: 1),
    );
    await tester.pumpAndSettle();
    verifyNever(() => ranking.add(any()));

    await unlock(tester);
    expect(handles, findsNWidgets(3));
    expect(moves(), hasLength(4));

    await tester.tap(find.byTooltip('Lock the order'));
    await tester.pumpAndSettle();
    expect(handles, findsNothing);
    semantics.dispose();
  });

  testWidgets('leaves out parks the user has not been to', (tester) async {
    await pump(
      tester,
      state: rankedOf(['yosemite', 'zion']),
      parks: loadedOf({'zion': ParkStatus.completed}),
    );

    expect(find.text('Zion'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('Yosemite'), findsNothing);
    expect(find.text('American Samoa'), findsNothing);
  });

  testWidgets('says how many visits and days each park has', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(
      tester,
      state: rankedOf(),
      parks: loadedOf(),
      visits: visitsBlocWith(
        VisitsState.loaded(
          visits: [
            visitOf(first: '2026-05-01', last: '2026-05-05'),
            visitOf(id: 2),
            visitOf(id: 3, park: 'yosemite'),
          ],
        ),
      ),
    );

    expect(find.text('UT ·\u{a0} 2 visits ·\u{a0} 6 days'), findsOneWidget);
    expect(find.text('CA ·\u{a0} 1 visit ·\u{a0} 1 day'), findsOneWidget);
    // Logging a visit does not set the status, which is still said.
    expect(
      find.semantics.byLabel(
        RegExp('Zion\nUT ·\u{a0} 2 visits ·\u{a0} 6 days ·\u{a0} Not visited'),
      ),
      findsOne,
    );
    semantics.dispose();
  });

  testWidgets('says what will appear while it is empty', (tester) async {
    await pump(tester, state: rankedOf(), parks: loadedOf());

    expect(
      find.textContaining("Parks you've been to show up here."),
      findsOneWidget,
    );
    expect(find.text('1'), findsNothing);
    expect(find.byTooltip('Unlock to change the order'), findsNothing);
  });

  testWidgets('tapping a park opens it, locked or not', (tester) async {
    for (final name in ['Zion', 'Yosemite']) {
      final visited = <String>[];
      await pump(tester, state: rankedOf(['zion']), visited: visited);
      if (name == 'Yosemite') await unlock(tester);
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();

      expect(visited, ['/parks/${name.toLowerCase()}']);
    }
  });

  testWidgets('says when the visits could not be read, and retries', (
    tester,
  ) async {
    final visits = visitsBlocWith(
      const VisitsState.error(VisitFailure.storage()),
    );
    await pump(tester, state: rankedOf(), visits: visits);

    expect(
      find.text("Your visits couldn't be read or saved on this device."),
      findsOneWidget,
    );
    // Parks marked as visited are still there.
    expect(find.text('Zion'), findsOneWidget);
    await tester.tap(find.widgetWithText(AdaptiveButton, 'Try again'));
    verify(() => visits.add(const VisitsEvent.started())).called(1);
  });

  Future<void> drag(WidgetTester tester, int from, Offset by) async {
    final handle = find.byIcon(AppIcons.dragHandle.material).at(from);
    final gesture = await tester.startGesture(tester.getCenter(handle));
    await tester.pump(const Duration(milliseconds: 100));
    for (var step = 0; step < 10; step++) {
      await gesture.moveBy(by / 10);
      await tester.pump(const Duration(milliseconds: 50));
    }
    await gesture.up();
    await tester.pumpAndSettle();
  }

  testWidgets('dragging a row down by its handle moves it', (tester) async {
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'yosemite', 'american-samoa']),
    );

    await unlock(tester);
    await drag(tester, 0, const Offset(0, 300));

    verify(() => ranking.add(_moved('zion', null, _all))).called(1);
  });

  testWidgets('dragging a row up by its handle moves it', (tester) async {
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'yosemite', 'american-samoa']),
    );
    final row = top(tester, 'Yosemite') - top(tester, 'Zion');

    await unlock(tester);
    await drag(tester, 2, Offset(0, -row));

    verify(() => ranking.add(_moved('american-samoa', 'yosemite', _all)))
        .called(1);
  });

  testWidgets('parks no longer in the catalog take no place', (tester) async {
    final semantics = tester.ensureSemantics();
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'gone-park', 'yosemite']),
      parks: loadedOf({
        'zion': ParkStatus.completed,
        'yosemite': ParkStatus.completed,
      }),
    );

    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsNothing);

    await unlock(tester);
    tester.semantics.customAction(
      find.semantics.byLabel(RegExp('Yosemite\nCA')),
      const CustomSemanticsAction(label: 'Move up'),
    );
    verify(() => ranking.add(_moved('yosemite', 'zion', ['zion', 'yosemite'])))
        .called(1);
    semantics.dispose();
  });

  testWidgets('screen readers can move a ranked park', (tester) async {
    final semantics = tester.ensureSemantics();
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'yosemite', 'american-samoa']),
    );
    final row = find.semantics.byLabel(RegExp('Yosemite\nCA'));
    await unlock(tester);

    // One node carries the rank, the park, the tap and the moves.
    expect(
      row,
      isSemantics(
        label: 'Rank 2\nYosemite\nCA ·\u{a0} Completed',
        hint: 'Opens the park',
        isButton: true,
        hasTapAction: true,
        customActions: const [
          CustomSemanticsAction(label: 'Move to the start'),
          CustomSemanticsAction(label: 'Move up'),
          CustomSemanticsAction(label: 'Move down'),
          CustomSemanticsAction(label: 'Move to the end'),
        ],
      ),
    );
    for (final (action, before) in [
      ('Move to the start', 'zion'),
      ('Move up', 'zion'),
      ('Move down', null),
      ('Move to the end', null),
    ]) {
      tester.semantics.customAction(row, CustomSemanticsAction(label: action));
      await tester.pump();
      verify(() => ranking.add(_moved('yosemite', before, _all))).called(1);
    }
    semantics.dispose();
  });

  testWidgets('a failed save is taken back and reported, each time', (
    tester,
  ) async {
    final getRankings = _MockGet();
    final changeRanking = _MockChange();
    var save = Completer<Either<RankingFailure, ParkRankings>>();
    when(() => getRankings(any()))
        .thenAnswer((_) async => right(rankingsOf(['zion', 'yosemite'])));
    when(() => changeRanking(any())).thenAnswer((_) => save.future);
    final ranking = RankingBloc(getRankings, changeRanking)
      ..add(const RankingEvent.started());
    addTearDown(ranking.close);
    await pumpParksPage(tester, _page(ranking), bloc: parksBlocWith(loaded));
    await tester.pumpAndSettle();

    await unlock(tester);
    for (var attempt = 0; attempt < 2; attempt++) {
      await drag(tester, 0, const Offset(0, 200));
      // The new order shows while it is being saved.
      expect(top(tester, 'Yosemite'), lessThan(top(tester, 'Zion')));

      save.complete(left(const RankingFailure.storage()));
      await tester.pumpAndSettle();

      expect(top(tester, 'Zion'), lessThan(top(tester, 'Yosemite')));
      expect(
        find.text("Wildlog couldn't read or save your ranking."),
        findsOneWidget,
      );
      ScaffoldMessenger.of(tester.element(find.byType(Scaffold).last))
          .removeCurrentSnackBar();
      await tester.pumpAndSettle();
      save = Completer();
    }
  });

  testWidgets('a dragged order is saved whole and survives a reload', (
    tester,
  ) async {
    final storage = FakeStorage();
    Future<RankingBloc> open() async {
      final repository = RankingRepositoryImpl(
        RankingLocalDataSourceImpl(storage),
        FakeClock(testNow),
        _MockLogger(),
      );
      final bloc = RankingBloc(
        GetRankings(repository),
        ChangeRanking(repository),
      )..add(const RankingEvent.started());
      addTearDown(bloc.close);
      await tester.pumpWidget(const SizedBox());
      await pumpParksPage(tester, _page(bloc), bloc: parksBlocWith(loaded));
      await tester.pumpAndSettle();
      return bloc;
    }

    // Nothing stored: the parks come in name order.
    await open();
    expect(top(tester, 'American Samoa'), lessThan(top(tester, 'Yosemite')));
    expect(top(tester, 'Yosemite'), lessThan(top(tester, 'Zion')));

    await unlock(tester);
    await drag(tester, 2, const Offset(0, -400));
    final reopened = await open();

    expect(top(tester, 'Zion'), lessThan(top(tester, 'American Samoa')));
    expect(top(tester, 'American Samoa'), lessThan(top(tester, 'Yosemite')));
    expect(
      reopened.state,
      RankingState.loaded(
        rankings: rankingsOf(['zion', 'american-samoa', 'yosemite']),
      ),
    );
  });

  testWidgets('reports nothing while the ranking reloads', (tester) async {
    await pumpParksPage(
      tester,
      _page(
        rankingBlocWith(
          rankedOf(),
          stream: Stream.value(const RankingState.loading()),
        ),
      ),
      bloc: parksBlocWith(loaded),
    );
    await tester.pump();

    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('says when the stored ranking could not be read', (tester) async {
    await pump(
      tester,
      state: rankedOf([], const Some(RankingFailure.corrupted())),
    );

    expect(
      find.textContaining("Your saved ranking couldn't be read."),
      findsOneWidget,
    );
    expect(find.text('Zion'), findsOneWidget);
  });

  testWidgets('still lists the visited parks when the ranking cannot be read', (
    tester,
  ) async {
    final visited = <String>[];
    final ranking = await pump(
      tester,
      state: const RankingState.error(RankingFailure.storage()),
      visited: visited,
    );

    expect(
      find.text("Wildlog couldn't read or save your ranking."),
      findsOneWidget,
    );
    expect(find.byIcon(AppIcons.dragHandle.material), findsNothing);
    expect(find.text('1'), findsNothing);
    await tester.tap(find.widgetWithText(AdaptiveButton, 'Try again'));
    verify(() => ranking.add(const RankingEvent.started())).called(1);
    await tester.tap(find.text('Zion'));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion']);
  });

  testWidgets('shows an error with a retry for the parks', (tester) async {
    final bloc = parksBlocWith(
      const ParksState.error(ParkFailure.catalogUnavailable()),
    );
    await pumpParksPage(tester, _page(rankingBlocWith(rankedOf())), bloc: bloc);

    expect(
      find.text("Wildlog couldn't read its list of parks."),
      findsOneWidget,
    );
    await tester.tap(find.widgetWithText(AdaptiveButton, 'Try again'));
    verify(() => bloc.add(const ParksEvent.started())).called(1);
  });

  for (final direction in TextDirection.values) {
    testWidgets('fits 2x text on a phone (${direction.name})', (tester) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(320, 640);
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pump(
        tester,
        state: rankedOf(['american-samoa', 'zion']),
        direction: direction,
        visits: visitsBlocWith(VisitsState.loaded(visits: [visitOf()])),
      );

      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.text('Yosemite'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, state: rankedOf(['zion']), theme: theme);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      semantics.dispose();
    });
  }
}

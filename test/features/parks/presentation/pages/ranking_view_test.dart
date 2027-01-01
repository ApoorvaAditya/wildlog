import 'dart:async';

import 'package:app_core/app_core.dart';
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
import 'package:wildlog/features/ranking/domain/entities/park_rankings.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/domain/value_objects/ranking_change.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../ranking/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

class _MockGet extends Mock implements GetRankings;

class _MockChange extends Mock implements ChangeRanking;

Widget _page(RankingBloc ranking) =>
    BlocProvider<RankingBloc>.value(value: ranking, child: const RankingView());

/// The row button labelled [label], found by its tooltip.
Finder _button(String label) => find.byWidgetPredicate(
  (widget) => widget is Tooltip && widget.message == label,
);

RankingEvent _changed(RankingChange change) =>
    RankingEvent.changed(country: us, change: change);

RankingEvent _moved(String id, String? before) => _changed(
  RankingChange.moved(
    parkId: parkIdOf(id),
    before: Option.fromNullable(before).map(parkIdOf),
  ),
);

void main() {
  final loaded = loadedOf({'zion': ParkStatus.completed});

  setUpAll(() {
    registerFallbackValue(const NoParams());
    registerFallbackValue(
      ChangeRankingParams(
        country: us,
        change: RankingChange.added(parkIdOf('zion')),
      ),
    );
  });

  Future<MockRankingBloc> pump(
    WidgetTester tester, {
    RankingState? state,
    List<String>? visited,
    ThemeData? theme,
    TextDirection? direction,
  }) async {
    final ranking = rankingBlocWith(state ?? rankedOf(['zion', 'yosemite']));
    final page = _page(ranking);
    await pumpParksPage(
      tester,
      direction == null
          ? page
          : Directionality(textDirection: direction, child: page),
      bloc: parksBlocWith(loaded),
      visited: visited,
      theme: theme,
    );
    return ranking;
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

  testWidgets('shows the ranked parks in order, then the others', (
    tester,
  ) async {
    await pump(tester, state: rankedOf(['zion', 'american-samoa']));

    expect(find.text('Your ranking'), findsOneWidget);
    expect(
      find.text('Drag the handle to put your favorite first.'),
      findsOneWidget,
    );
    expect(find.text('UT · Completed'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsNothing);
    expect(top(tester, 'Zion'), lessThan(top(tester, 'American Samoa')));
    expect(
      top(tester, 'American Samoa'),
      lessThan(top(tester, 'Not ranked yet')),
    );
    expect(top(tester, 'Not ranked yet'), lessThan(top(tester, 'Yosemite')));
  });

  testWidgets('says how to start when nothing is ranked', (tester) async {
    await pump(tester, state: rankedOf());

    expect(find.textContaining('Nothing ranked yet.'), findsOneWidget);
    expect(find.text('1'), findsNothing);
    expect(find.byIcon(AppIcons.add.material), findsNWidgets(4));
    expect(find.byIcon(AppIcons.dragHandle.material), findsNothing);
  });

  testWidgets('has no unranked section once every park is ranked', (
    tester,
  ) async {
    await pump(tester, state: rankedOf(['zion', 'yosemite', 'american-samoa']));

    expect(find.text('Not ranked yet'), findsNothing);
  });

  testWidgets('tapping a park opens it, ranked or not', (tester) async {
    for (final name in ['Zion', 'Yosemite']) {
      final visited = <String>[];
      await pump(tester, state: rankedOf(['zion']), visited: visited);
      await tester.tap(find.text(name));
      await tester.pumpAndSettle();

      expect(visited, ['/parks/${name.toLowerCase()}']);
    }
  });

  testWidgets('a park is added and removed with its button', (tester) async {
    final ranking = await pump(tester, state: rankedOf(['zion']));

    await tester.tap(_button('Add Yosemite to your ranking'));
    await tester.tap(_button('Remove Zion from your ranking'));

    verify(
      () => ranking.add(_changed(RankingChange.added(parkIdOf('yosemite')))),
    ).called(1);
    verify(() => ranking.add(_changed(RankingChange.removed(parkIdOf('zion')))))
        .called(1);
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

    await drag(tester, 0, const Offset(0, 300));

    verify(() => ranking.add(_moved('zion', null))).called(1);
  });

  testWidgets('dragging a row up by its handle moves it', (tester) async {
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'yosemite', 'american-samoa']),
    );
    final row = top(tester, 'Yosemite') - top(tester, 'Zion');

    await drag(tester, 2, Offset(0, -row));

    verify(() => ranking.add(_moved('american-samoa', 'yosemite'))).called(1);
  });

  testWidgets('parks no longer in the catalog take no place', (tester) async {
    final semantics = tester.ensureSemantics();
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'gone-park', 'yosemite']),
    );

    expect(find.text('2'), findsOneWidget);
    expect(find.text('3'), findsNothing);

    tester.semantics.customAction(
      find.semantics.byLabel(RegExp('Yosemite\nCA')),
      const CustomSemanticsAction(label: 'Move up'),
    );
    verify(() => ranking.add(_moved('yosemite', 'zion'))).called(1);
    semantics.dispose();
  });

  testWidgets('screen readers can move a ranked park', (tester) async {
    final semantics = tester.ensureSemantics();
    final ranking = await pump(
      tester,
      state: rankedOf(['zion', 'yosemite', 'american-samoa']),
    );
    final row = find.semantics.byLabel(RegExp('Yosemite\nCA'));

    // One node carries the rank, the park, the tap and the moves.
    expect(
      row,
      isSemantics(
        label: 'Rank 2\nYosemite\nCA · Not visited',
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
      verify(() => ranking.add(_moved('yosemite', before))).called(1);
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

  testWidgets('says when the stored ranking could not be read', (tester) async {
    await pump(
      tester,
      state: rankedOf([], const Some(RankingFailure.corrupted())),
    );

    expect(
      find.textContaining("Your saved ranking couldn't be read."),
      findsOneWidget,
    );
    expect(_button('Add Zion to your ranking'), findsOneWidget);
  });

  testWidgets('still lists the parks when the ranking cannot be read', (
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
    expect(find.byIcon(AppIcons.add.material), findsOneWidget);
    expect(_button('Add Zion to your ranking'), findsNothing);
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

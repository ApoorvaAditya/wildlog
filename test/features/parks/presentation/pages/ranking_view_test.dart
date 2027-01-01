import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/ranking_view.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_list.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../helpers.dart';
import 'parks_test_app.dart';

void main() {
  final loaded = loadedOf({'zion': ParkStatus.completed});

  for (final (name, state) in [
    ('before loading starts', const ParksState.initial()),
    ('while loading', const ParksState.loading()),
  ]) {
    testWidgets('shows a spinner $name', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpParksPage(
        tester,
        const RankingView(),
        bloc: parksBlocWith(state),
      );

      expect(find.bySemanticsLabel('Loading'), findsOneWidget);
      expect(find.byType(ParkList), findsNothing);
      semantics.dispose();
    });
  }

  testWidgets('lists every park with its status', (tester) async {
    await pumpParksPage(
      tester,
      const RankingView(),
      bloc: parksBlocWith(loaded),
    );

    expect(find.text('Wildlog'), findsOneWidget);
    expect(find.text('Ranking'), findsOneWidget);
    expect(find.text('UT · Completed'), findsOneWidget);
    expect(find.text('CA · Not visited'), findsOneWidget);
    expect(find.text('AS · Not visited'), findsOneWidget);
  });

  testWidgets('tapping a park opens it', (tester) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      const RankingView(),
      bloc: parksBlocWith(loaded),
      visited: visited,
    );

    await tester.tap(find.text('Zion'));
    await tester.pumpAndSettle();

    expect(visited, ['/parks/zion']);
  });

  testWidgets('shows an error with a retry', (tester) async {
    final bloc = parksBlocWith(
      const ParksState.error(ParkFailure.catalogUnavailable()),
    );
    await pumpParksPage(tester, const RankingView(), bloc: bloc);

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
        ..physicalSize = const Size(390, 720);
      addTearDown(tester.view.reset);
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpParksPage(
        tester,
        Directionality(textDirection: direction, child: const RankingView()),
        bloc: parksBlocWith(loaded),
      );

      expect(tester.takeException(), isNull);
      await tester.scrollUntilVisible(
        find.text('Zion'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(find.text('Zion'), findsOneWidget);
    });
  }

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpParksPage(
        tester,
        const RankingView(),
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
}

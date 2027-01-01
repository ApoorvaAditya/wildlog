import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../visits/helpers.dart';
import '../../helpers.dart';
import 'parks_test_app.dart';

void main() {
  final loaded = loadedOf({'zion': ParkStatus.mostlyComplete});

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
    ChoiceChip chip(String label) =>
        tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, label));
    expect(chip('Mostly complete').selected, isTrue);
    expect(chip('Completed').selected, isFalse);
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
    await tester.tap(find.text('Completed'));
    verify(
      () => bloc.add(
        ParksEvent.statusChanged(
          parkId: parkIdOf('zion'),
          status: ParkStatus.completed,
        ),
      ),
    ).called(1);
  });

  testWidgets('a park with a visit cannot be marked not visited', (
    tester,
  ) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
      visits: visitsBlocWith(VisitsState.loaded(visits: [visitOf()])),
    );
    ChoiceChip chip(String label) =>
        tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, label));
    expect(chip('Not visited').onSelected, isNull);
    expect(chip('Completed').onSelected, isNotNull);
    expect(
      find.text(
        "You've logged a visit here, so it can't be marked not visited.",
      ),
      findsOneWidget,
    );
  });

  testWidgets('a park without a visit can be marked not visited', (
    tester,
  ) async {
    await pumpParksPage(
      tester,
      const ParkView(parkId: 'zion'),
      bloc: parksBlocWith(loaded),
    );
    expect(
      tester
          .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Not visited'))
          .onSelected,
      isNotNull,
    );
    expect(find.textContaining("can't be marked"), findsNothing);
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
      expect(find.text('Apr 10, 2026 to Apr 12, 2026'), findsOneWidget);
      expect(find.text('With Sam, Lee'), findsOneWidget);
      expect(find.text('Jul 4, 2019'), findsOneWidget);
      expect(find.text('Dec 1, 2026'), findsNothing);
      expect(find.text('No visits logged yet.'), findsNothing);
      await tester.tap(find.text('Jul 4, 2019'));
      await tester.pumpAndSettle();
      expect(visited, ['/parks/zion/visits/${idOf(2).value}']);
    });

    testWidgets('a failed save shows a snack bar', (tester) async {
      await pumpParksPage(
        tester,
        const ParkView(parkId: 'zion'),
        bloc: parksBlocWith(loaded),
        visits: visitsBlocWith(
          const VisitsState.loaded(visits: []),
          stream: Stream.value(
            const VisitsState.loaded(
              visits: [],
              failure: Some(VisitFailure.corruptedData()),
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text("Your saved visits couldn't be read."), findsOneWidget);
    });
  });
}

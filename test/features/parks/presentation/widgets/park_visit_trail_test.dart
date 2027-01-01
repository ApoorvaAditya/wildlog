import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_visit_trail.dart';
import 'package:wildlog/features/plans/domain/failures/plan_failure.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/domain/value_objects/visit_notes.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../plans/helpers.dart';
import '../../../visits/helpers.dart';
import '../../helpers.dart';
import '../pages/parks_test_app.dart';

void main() {
  final zion = parkIdOf('zion');
  final park = catalogOf().byId(zion).toNullable()!;

  setUpAll(() => registerFallbackValue(const ParkPlansEvent.started()));

  Future<List<String>> pump(
    WidgetTester tester, {
    VisitsState visits = const VisitsState.loaded(visits: []),
    ParkPlansBloc? plans,
    ThemeData? theme,
  }) async {
    final visited = <String>[];
    await pumpParksPage(
      tester,
      ContourBackdrop(
        child: Scaffold(
          body: ListView(children: [ParkVisitTrail(park: park)]),
        ),
      ),
      bloc: parksBlocWith(loadedOf()),
      visits: visitsBlocWith(visits),
      plans: plans,
      visited: visited,
      theme: theme,
    );
    await tester.pumpAndSettle();
    return visited;
  }

  VisitsState withVisits(List<({String first, String? last})> days) =>
      VisitsState.loaded(
        visits: [
          for (final (index, day) in days.indexed)
            visitOf(id: index + 1, first: day.first, last: day.last),
        ],
      );

  testWidgets('a visit shows all that it has', (tester) async {
    await pump(tester, visits: VisitsState.loaded(visits: [fullVisit()]));
    expect(find.text('Apr 10 – 12'), findsOneWidget);
    expect(find.text('2026  •  3 days'), findsOneWidget);
    expect(find.text('Angels Landing'), findsOneWidget);
    expect(
      find.text(
        'With Sam  •  Stayed at Watchman  •  Passport stamp  •  Magnet',
      ),
      findsOneWidget,
    );
    expect(tester.widget<Text>(find.text('Windy')).maxLines, 3);
  });

  testWidgets('a visit with only its days has one line', (tester) async {
    await pump(tester, visits: withVisits([(first: '2026-06-14', last: null)]));
    expect(find.text('Jun 14'), findsOneWidget);
    expect(find.text('2026  •  1 day'), findsOneWidget);
    expect(find.textContaining('Passport'), findsNothing);
  });

  testWidgets('a stamp alone is shown', (tester) async {
    await pump(
      tester,
      visits: VisitsState.loaded(
        visits: [
          visitOf().copyWith(
            souvenirs: fullVisit().souvenirs.copyWith(magnet: false),
          ),
        ],
      ),
    );
    expect(find.text('Passport stamp'), findsOneWidget);
  });

  testWidgets('writes days across months and years', (tester) async {
    await pump(
      tester,
      visits: withVisits([
        (first: '2026-12-30', last: '2027-01-02'),
        (first: '2026-05-30', last: '2026-06-02'),
      ]),
    );
    expect(find.text('Dec 30 – Jan 2'), findsOneWidget);
    expect(find.text('2026–2027  •  4 days'), findsOneWidget);
    expect(find.text('May 30 – Jun 2'), findsOneWidget);
  });

  testWidgets('writes Spanish days with the month after them', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('es'));
    await initializeDateFormatting('es');
    final may27 = DateTime(2026, 5, 27);
    final may31 = DateTime(2026, 5, 31);
    final jun2 = DateTime(2026, 6, 2);
    expect(l10n.trailDay(may27), '27 may');
    expect(l10n.trailSameMonth(may27, may31, may27, may31), '27 – 31 may');
    expect(l10n.trailRange(may27, jun2), '27 may – 2 jun');
  });

  testWidgets('says whole dates to a screen reader, and opens the visit', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    final visited = await pump(
      tester,
      visits: withVisits([(first: '2026-04-10', last: '2026-04-12')]),
    );
    final label = find.bySemanticsLabel(
      RegExp('Apr 10, 2026 to Apr 12, 2026, 3 days'),
    );
    expect(
      tester.getSemantics(label),
      isSemantics(isButton: true, hint: 'Opens the visit'),
    );
    await tester.tap(find.text('Apr 10 – 12'));
    await tester.pumpAndSettle();
    expect(visited, ['/parks/zion/visits/${idOf(1).value}']);
    semantics.dispose();
  });

  testWidgets('a park not visited asks what to see', (tester) async {
    await pump(tester);
    expect(find.text('TO SEE'), findsOneWidget);
    expect(find.text('Add what you want to see'), findsOneWidget);
    expect(find.text('No visits logged yet.'), findsOneWidget);
  });

  testWidgets('a visited park asks what to do next time', (tester) async {
    await pump(tester, visits: withVisits([(first: '2026-06-14', last: null)]));
    expect(find.text('NEXT TIME'), findsOneWidget);
    expect(find.text('Add what to do next time'), findsOneWidget);
  });

  testWidgets('before the visits are loaded, does not claim none', (
    tester,
  ) async {
    for (final state in const [
      VisitsState.loading(),
      VisitsState.error(VisitFailure.storage()),
    ]) {
      await pump(tester, visits: state);
      expect(find.text('NEXT TIME'), findsOneWidget);
      expect(find.text('No visits logged yet.'), findsNothing);
    }
  });

  testWidgets('offers no plan until the plans are loaded', (tester) async {
    for (final state in const [
      ParkPlansState.initial(),
      ParkPlansState.loading(),
    ]) {
      await pump(tester, plans: plansBlocWith(state));
      expect(find.text('TO SEE'), findsNothing);
    }
  });

  testWidgets('plans that cannot be read can be asked for again', (
    tester,
  ) async {
    final plans = plansBlocWith(
      const ParkPlansState.error(PlanFailure.storage()),
    );
    await pump(tester, plans: plans);
    expect(
      find.text("Your plans couldn't be read or saved on this device."),
      findsOneWidget,
    );
    await tester.tap(find.text('Try again'));
    verify(() => plans.add(const ParkPlansEvent.started())).called(1);
  });

  testWidgets('says that the stored plans were unreadable', (tester) async {
    await pump(
      tester,
      plans: plansBlocWith(plannedOf({}, const Some(PlanFailure.corrupted()))),
    );
    expect(find.text("Your saved plans couldn't be read."), findsOneWidget);
  });

  testWidgets('a failed save is told', (tester) async {
    final plans = MockParkPlansBloc();
    whenListen(
      plans,
      Stream.value(
        ParkPlansState.loaded(
          plans: plansOf(),
          saveFailure: const Some(PlanFailure.storage()),
        ),
      ),
      initialState: plannedOf(),
    );
    await pump(tester, plans: plans);
    expect(
      find.text("Your plans couldn't be read or saved on this device."),
      findsOneWidget,
    );
  });

  group('editing the plan', () {
    Future<MockParkPlansBloc> open(
      WidgetTester tester, [
      Map<String, String> texts = const {},
    ]) async {
      final plans = plansBlocWith(plannedOf(texts));
      await pump(tester, plans: plans);
      await tester.tap(find.text('TO SEE'));
      await tester.pumpAndSettle();
      return plans;
    }

    ParkPlansEvent changedTo(Option<VisitNotes> text) =>
        ParkPlansEvent.changed(parkId: zion, text: text);

    testWidgets('saves what is typed', (tester) async {
      final plans = await open(tester);
      await tester.enterText(find.byType(TextField), ' The Narrows\nAt dawn ');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      verify(
        () => plans.add(changedTo(some(textOfPlan('The Narrows\nAt dawn')))),
      ).called(1);
      expect(find.byType(TextField), findsNothing);
    });

    testWidgets('starts from the text, and emptying it removes it', (
      tester,
    ) async {
      final plans = await open(tester, {'zion': 'The Narrows'});
      expect(
        tester.widget<TextField>(find.byType(TextField)).controller?.text,
        'The Narrows',
      );
      await tester.enterText(find.byType(TextField), '   ');
      await tester.pump();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      verify(() => plans.add(changedTo(const None()))).called(1);
    });

    testWidgets('the field keeps its name when it has text', (tester) async {
      final semantics = tester.ensureSemantics();
      await open(tester, {'zion': 'The Narrows'});
      expect(
        tester.getSemantics(find.byType(TextField)),
        isSemantics(isTextField: true, label: 'To see', value: 'The Narrows'),
      );
      semantics.dispose();
    });

    for (final direction in TextDirection.values) {
      testWidgets('Save can be reached at twice the text size with the '
          'keyboard open (${direction.name})', (tester) async {
        tester.view
          ..physicalSize = const Size(320, 640)
          ..devicePixelRatio = 1
          ..viewInsets = const FakeViewPadding(bottom: 300);
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(tester.view.reset);
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final plans = plansBlocWith(plannedOf({'zion': 'The Narrows ' * 20}));
        await pumpParksPage(
          tester,
          Directionality(
            textDirection: direction,
            child: Scaffold(
              body: ListView(children: [ParkVisitTrail(park: park)]),
            ),
          ),
          bloc: parksBlocWith(loadedOf()),
          plans: plans,
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text('TO SEE'));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        await tester.ensureVisible(find.text('Save'));
        await tester.pumpAndSettle();
        expect(find.text('Save').hitTestable(), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('Cancel changes nothing', (tester) async {
      final plans = await open(tester);
      await tester.enterText(find.byType(TextField), 'Never mind');
      await tester.pump();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      verifyNever(() => plans.add(any()));
    });

    testWidgets('a text that is too long cannot be saved', (tester) async {
      final plans = await open(tester);
      // One character to the field, two to the store.
      await tester.enterText(
        find.byType(TextField),
        '🌲' * VisitNotes.maxLength,
      );
      await tester.pump();
      expect(find.text('This is too long.'), findsOneWidget);
      await tester.tap(find.text('Save'), warnIfMissed: false);
      await tester.pumpAndSettle();
      verifyNever(() => plans.add(any()));
    });
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(
        tester,
        visits: VisitsState.loaded(
          visits: [
            fullVisit(),
            visitOf(first: '2019-07-04'),
          ],
        ),
        plans: plansBlocWith(plannedOf({'zion': 'The Narrows'})),
        theme: theme,
      );
      Future<void> check() async {
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      await check();
      await tester.tap(find.text('The Narrows'));
      await tester.pumpAndSettle();
      await check();
      semantics.dispose();
    });
  }

  for (final direction in TextDirection.values) {
    testWidgets('fits 320 wide at twice the text size (${direction.name})', (
      tester,
    ) async {
      tester.view
        ..physicalSize = const Size(320, 1600)
        ..devicePixelRatio = 1;
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await pumpParksPage(
        tester,
        Directionality(
          textDirection: direction,
          child: Scaffold(
            body: ListView(children: [ParkVisitTrail(park: park)]),
          ),
        ),
        bloc: parksBlocWith(loadedOf()),
        visits: visitsBlocWith(VisitsState.loaded(visits: [fullVisit()])),
        plans: plansBlocWith(plannedOf({'zion': 'The Narrows ' * 20})),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/visits/domain/entities/activity.dart';
import 'package:wildlog/features/visits/domain/entities/photo_ref.dart';
import 'package:wildlog/features/visits/domain/entities/souvenirs.dart';
import 'package:wildlog/features/visits/domain/entities/visit_draft.dart';
import 'package:wildlog/features/visits/domain/failures/visit_failure.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_view.dart';
import 'package:wildlog/features/visits/presentation/widgets/permit_ticket.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../parks/helpers.dart';
import '../../../parks/presentation/pages/parks_test_app.dart';
import '../../helpers.dart';

final ParksState _parksLoaded = loadedOf({});

/// Pumps the form at `/form` above a page at `/`, so saving can go back.
Future<void> _pumpForm(
  WidgetTester tester, {
  String parkId = 'zion',
  String? visitId,
  ParksState? parks,
  VisitsState? visits,
  MockVisitsBloc? visitsBloc,
  ThemeData? theme,
}) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = const Size(500, 3000);
  addTearDown(tester.view.reset);
  final router = GoRouter(
    initialLocation: '/form',
    routes: [
      GoRoute(
        path: '/',
        builder: (_, _) => const Text('park page'),
        routes: [
          GoRoute(
            path: 'form',
            builder: (_, _) => VisitFormView(
              parkId: parkId,
              visitId: visitId,
              today: dayOf('2026-12-30'),
              newId: () => idOf(50),
            ),
          ),
        ],
      ),
    ],
  );
  addTearDown(router.dispose);
  return tester.pumpWidget(
    MultiBlocProvider(
      providers: [
        BlocProvider<ParksBloc>.value(
          value: parksBlocWith(parks ?? _parksLoaded),
        ),
        BlocProvider<VisitsBloc>.value(
          value:
              visitsBloc ??
              visitsBlocWith(visits ?? const VisitsState.loaded(visits: [])),
        ),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: theme ?? AppTheme.light(),
        locale: const Locale('en'),
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
}

/// The draft the form sent with Save.
VisitDraft _savedDraft(MockVisitsBloc bloc) {
  final event = verify(() => bloc.add(captureAny())).captured.single;
  return switch (event) {
    VisitsSaved(:final draft) => draft,
    _ => fail('not a save: $event'),
  };
}

/// The field with [label] as its heading or, if it has none, as its hint.
Finder _field(String label) {
  final hinted = find.widgetWithText(TextField, label);
  return hinted.evaluate().isNotEmpty
      ? hinted
      : find.descendant(
          of: find.widgetWithText(PermitTextField, label),
          matching: find.byType(TextField),
        );
}

void main() {
  setUpAll(() => registerFallbackValue(const VisitsEvent.started()));

  testWidgets('a new visit starts today and saves with its fields', (
    tester,
  ) async {
    final bloc = visitsBlocWith(const VisitsState.loaded(visits: []));
    await _pumpForm(tester, visitsBloc: bloc);
    expect(find.text('Add visit'), findsOneWidget);
    expect(find.text('Zion'), findsOneWidget);
    expect(find.text('Dec 30, 2026'), findsNWidgets(2));
    expect(find.text('Delete visit'), findsNothing);

    await tester.enterText(_field('Add a name'), 'Sam');
    await tester.pump();
    await tester.tap(find.text('Add person'));
    await tester.pump();
    await tester.enterText(_field('Add a name'), 'Lee');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(find.text('Sam'), findsOneWidget);
    expect(find.text('Lee'), findsOneWidget);
    await tester.tap(find.byTooltip('Remove Lee'));
    await tester.pump();
    expect(find.text('Lee'), findsNothing);

    await tester.enterText(_field('Stayed at'), 'Watchman');
    await tester.enterText(_field('Add an activity'), 'Angels Landing');
    await tester.enterText(_field('AllTrails link'), trailLink);
    await tester.pump();
    await tester.tap(find.text('Add activity'));
    await tester.pump();
    expect(find.text('Angels Landing'), findsOneWidget);
    await tester.enterText(_field('Add an activity'), 'Swim');
    await tester.pump();
    await tester.tap(find.text('Add activity'));
    await tester.pump();
    await tester.tap(find.byTooltip('Remove Swim'));
    await tester.pump();

    await tester.tap(find.bySemanticsLabel('4 of 5'));
    await tester.pump();
    await tester.enterText(_field('Notes'), 'Windy');
    await tester.enterText(_field('Google Photos album link'), albumLink);
    await tester.tap(find.text('Passport stamp'));
    await tester.tap(find.text('Magnet'));
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final draft = _savedDraft(bloc);
    expect(draft.id, const None());
    expect(draft.parkId, parkIdOf('zion'));
    expect(draft.dates, datesOf('2026-12-30'));
    expect(draft.companions.map((c) => c.value), ['Sam']);
    expect(draft.stayedAt.map((s) => s.value), const Some('Watchman'));
    expect(draft.activities.map((a) => a.name.value), ['Angels Landing']);
    expect(draft.activities.single.id, idOf(50));
    expect(
      draft.activities.single.allTrails.map((u) => '$u'),
      const Some(trailLink),
    );
    expect(draft.rating.map((r) => r.value), const Some(4));
    expect(draft.notes.map((n) => n.value), const Some('Windy'));
    expect(draft.photos, hasLength(1));
    expect(draft.souvenirs, const Souvenirs(passportStamp: true, magnet: true));
    expect(find.text('park page'), findsOneWidget);
  });

  testWidgets('an edited visit keeps its id and phone photos', (tester) async {
    final visit = fullVisit();
    final bloc = visitsBlocWith(VisitsState.loaded(visits: [visit]));
    await _pumpForm(tester, visitId: visit.id.value, visitsBloc: bloc);
    expect(find.text('Edit visit'), findsOneWidget);
    expect(find.text('Apr 10, 2026'), findsOneWidget);
    expect(find.text('Apr 12, 2026'), findsOneWidget);
    expect(find.text(trailLink), findsOneWidget);

    // Tapping the chosen rating clears it.
    await tester.tap(find.bySemanticsLabel('4 of 5'));
    await tester.pump();
    await tester.enterText(_field('Google Photos album link'), '');
    await tester.pump();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final draft = _savedDraft(bloc);
    expect(draft.id, Some(visit.id));
    expect(draft.rating, const None());
    expect(draft.photos, [
      for (final photo in visit.photos)
        if (photo case DevicePhotoRef()) photo,
    ]);
    expect(draft.activities, <Activity>[...visit.activities]);
  });

  testWidgets('invalid input disables Save and says why', (tester) async {
    await _pumpForm(tester);
    await tester.enterText(_field('Google Photos album link'), 'nope');
    await tester.enterText(_field('AllTrails link'), 'nope');
    await tester.enterText(_field('Notes'), 'a' * 10001);
    await tester.enterText(_field('Stayed at'), 'a' * 201);
    await tester.pump();
    expect(find.text("That isn't a Google Photos album link."), findsOneWidget);
    expect(find.text("That isn't an AllTrails link."), findsOneWidget);
    expect(find.text('This is too long.'), findsNWidgets(2));
    FilledButton save() =>
        tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Save'));
    expect(save().onPressed, isNull);
    expect(
      tester
          .widget<TextButton>(find.widgetWithText(TextButton, 'Add activity'))
          .onPressed,
      isNull,
    );
  });

  testWidgets('picking days: arriving later moves the last day along', (
    tester,
  ) async {
    final bloc = visitsBlocWith(const VisitsState.loaded(visits: []));
    await _pumpForm(tester, visitsBloc: bloc);
    // Leave before arriving: invalid.
    await tester.tap(find.text('Dec 30, 2026').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('1'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(
      find.text("The last day can't be before the first."),
      findsOneWidget,
    );

    // Arrive on the 31st: the last day follows.
    await tester.tap(find.text('Dec 30, 2026'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('31'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Dec 31, 2026'), findsNWidgets(2));

    // Closing the picker changes nothing.
    await tester.tap(find.text('Dec 31, 2026').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Dec 31, 2026'), findsNWidgets(2));
  });

  testWidgets('deleting asks first, then deletes and goes back', (
    tester,
  ) async {
    final visit = fullVisit();
    final bloc = visitsBlocWith(VisitsState.loaded(visits: [visit]));
    await _pumpForm(tester, visitId: visit.id.value, visitsBloc: bloc);
    await tester.tap(find.text('Delete visit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    verifyNever(() => bloc.add(any()));

    await tester.tap(find.text('Delete visit'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete visit').last);
    await tester.pumpAndSettle();
    verify(() => bloc.add(VisitsEvent.deleted(visit.id))).called(1);
    expect(find.text('park page'), findsOneWidget);
  });

  group('shows a message', () {
    for (final (name, parkId, visitId, parks, visits, text) in [
      (
        'for an unknown park',
        'acadia',
        null,
        null,
        null,
        "This park isn't in Wildlog.",
      ),
      (
        'for an unknown visit',
        'zion',
        'v9',
        null,
        null,
        "This visit isn't in Wildlog.",
      ),
      (
        'for a visit to another park',
        'yosemite',
        idOf(1).value,
        null,
        VisitsState.loaded(visits: [visitOf()]),
        "This visit isn't in Wildlog.",
      ),
      (
        'when the parks fail',
        'zion',
        null,
        const ParksState.error(ParkFailure.storage()),
        null,
        null,
      ),
      (
        'when the visits fail',
        'zion',
        null,
        null,
        const VisitsState.error(VisitFailure.storage()),
        "Your visits couldn't be read or saved on this device.",
      ),
    ]) {
      testWidgets(name, (tester) async {
        await _pumpForm(
          tester,
          parkId: parkId,
          visitId: visitId,
          parks: parks,
          visits: visits,
        );
        expect(find.text('Save'), findsNothing);
        if (text != null) expect(find.text(text), findsOneWidget);
      });
    }
  });

  for (final theme in [AppTheme.light(), AppTheme.dark()]) {
    testWidgets(
      'meets the accessibility guidelines, ${theme.brightness.name}',
      (tester) async {
        final semantics = tester.ensureSemantics();
        final visit = fullVisit();
        await _pumpForm(
          tester,
          visitId: visit.id.value,
          visits: VisitsState.loaded(visits: [visit]),
          theme: theme,
        );
        await tester.pumpAndSettle();
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      },
    );
  }

  testWidgets('shows a spinner while loading', (tester) async {
    await _pumpForm(tester, visits: const VisitsState.loading());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}

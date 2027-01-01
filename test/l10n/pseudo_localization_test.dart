import 'dart:io';

import 'package:app_core/testing.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show None;
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/app/not_found_page.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/design_system/user_text.dart';
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wildlog/features/parks/domain/failures/park_failure.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/parks/presentation/pages/calendar_view.dart';
import 'package:wildlog/features/parks/presentation/pages/home_view.dart';
import 'package:wildlog/features/parks/presentation/pages/park_view.dart';
import 'package:wildlog/features/parks/presentation/pages/ranking_view.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_picker.dart';
import 'package:wildlog/features/plans/presentation/bloc/park_plans_bloc.dart';
import 'package:wildlog/features/plans/presentation/widgets/plan_editor.dart';
import 'package:wildlog/features/ranking/domain/failures/ranking_failure.dart';
import 'package:wildlog/features/ranking/presentation/bloc/ranking_bloc.dart';
import 'package:wildlog/features/settings/domain/entities/app_settings.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/pages/settings_page.dart';
import 'package:wildlog/features/stats/presentation/widgets/stats_section.dart';
import 'package:wildlog/features/visits/presentation/bloc/visits_bloc.dart';
import 'package:wildlog/features/visits/presentation/pages/visit_form_view.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

// The generator lives in tool/, outside this package's lib.
import '../../tool/pseudo_localizations.dart';
import '../features/parks/helpers.dart';
import '../features/parks/presentation/pages/parks_test_app.dart';
import '../features/plans/helpers.dart';
import '../features/ranking/helpers.dart';
import '../features/visits/helpers.dart';
import '../helpers/fake_share.dart';
import '../helpers/pseudo.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

String _squash(String source) => source.replaceAll(RegExp(r'\s+'), '');

/// Pumps [screen] at phone size, with pseudo-localized strings, [scale] times
/// the text size and the given [direction].
Future<void> _pump(
  WidgetTester tester,
  Widget screen, {
  double scale = 1,
  TextDirection direction = TextDirection.ltr,
}) async {
  tester.view
    ..devicePixelRatio = 3
    ..physicalSize = const Size(390 * 3, 720 * 3);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      locale: const Locale('en'),
      localizationsDelegates: pseudoLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context)
            .copyWith(textScaler: TextScaler.linear(scale)),
        child: Directionality(textDirection: direction, child: child!),
      ),
      home: screen,
    ),
  );
  await tester.pump();
}

/// Every text on screen that is not pseudo-localized, except texts written in
/// their own language on purpose (language names carry a `locale`) and text
/// the user wrote ([UserText]).
List<String> _unlocalized(WidgetTester tester) => [
  for (final element in tester.elementList(find.byType(Text)))
    if (element.widget case final Text text
        when element.findAncestorWidgetOfExactType<UserText>() == null &&
            text.locale == null &&
            !isPseudoLocalized(text.data ?? ''))
      text.data ?? '',
];

void main() {
  group('pseudoLocalize', () {
    test('accents, lengthens and brackets', () {
      expect(pseudoLocalize('Retry'), '[Ŕéţŕý ƒîļļ]');
      expect(pseudoLocalize('A b, 1!').startsWith('[À ƀ, 1!'), isTrue);
      expect(
        pseudoLocalize('Hello world').length,
        greaterThanOrEqualTo('Hello world'.length * 1.4),
      );
    });

    test('keeps the empty string empty, and knows what is localized', () {
      expect(pseudoLocalize(''), '');
      expect(isPseudoLocalized(pseudoLocalize('Hi')), isTrue);
      expect(isPseudoLocalized('42'), isTrue);
      expect(isPseudoLocalized('Hi'), isFalse);
    });
  });

  test('the committed pseudo localizations are up to date', () {
    final source = File('lib/l10n/gen/app_localizations.dart')
        .readAsStringSync();
    final committed = File('test/helpers/pseudo_localizations.dart')
        .readAsStringSync();
    expect(
      _squash(committed),
      _squash(generatePseudoLocalizations(source)),
      reason: 'Run: fvm dart run tool/pseudo_localizations.dart',
    );
  });

  group('screens at twice the text size, with longer strings', () {
    for (final direction in TextDirection.values) {
      group(direction.name, () {
        testWidgets('NotFoundPage', (tester) async {
          await _pump(
            tester,
            const NotFoundPage(),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });

        final loaded = loadedOf({'zion': ParkStatus.needToGoBack});
        for (final entry in {
          'home': (loaded, HomeView(share: FakeShareService())),
          'home error': (
            const ParksState.error(ParkFailure.catalogUnavailable()),
            HomeView(share: FakeShareService()),
          ),
          'park': (loaded, const ParkView(parkId: 'zion')),
          // April 2026 has the visit below.
          'calendar': (
            loaded,
            CalendarView(clock: FakeClock(DateTime(2026, 4, 20))),
          ),
          'ranking': (
            loaded,
            BlocProvider<RankingBloc>.value(
              value: rankingBlocWith(rankedOf(['zion'])),
              child: const RankingView(),
            ),
          ),
          'ranking empty': (
            loadedOf(),
            MultiBlocProvider(
              providers: [
                BlocProvider<VisitsBloc>.value(
                  value: visitsBlocWith(const VisitsState.loaded(visits: [])),
                ),
                BlocProvider<RankingBloc>.value(
                  value: rankingBlocWith(rankedOf()),
                ),
              ],
              child: const RankingView(),
            ),
          ),
          'ranking error': (
            loaded,
            BlocProvider<RankingBloc>.value(
              value: rankingBlocWith(
                const RankingState.error(RankingFailure.storage()),
              ),
              child: const RankingView(),
            ),
          ),
          'plan editor': (
            loaded,
            // Its label and hint are the caller's, so they are the app's own
            // pseudo strings.
            Scaffold(
              body: SingleChildScrollView(
                child: PlanEditor(
                  label: pseudoLocalize('Next time'),
                  hint: pseudoLocalize('Add what to do next time'),
                  current: const None(),
                ),
              ),
            ),
          ),
          'park picker': (
            loaded,
            Scaffold(body: ParkPicker(catalog: catalogOf())),
          ),
          'stats': (
            loaded,
            ContourBackdrop(
              child: Scaffold(
                body: SingleChildScrollView(
                  child: StatsSection(
                    onParkSelected: (_) {},
                    overview: overviewOf(const {
                      'zion': ParkStatus.needToGoBack,
                    }),
                  ),
                ),
              ),
            ),
          ),
          'park not found': (loaded, const ParkView(parkId: 'acadia')),
          'new visit': (
            loaded,
            VisitFormView(
              parkId: 'zion',
              today: dayOf('2026-12-30'),
              newId: () => idOf(99),
            ),
          ),
          'visit': (
            loaded,
            VisitFormView(
              parkId: 'zion',
              visitId: idOf(7).value,
              today: dayOf('2026-12-30'),
              newId: () => idOf(99),
            ),
          ),
        }.entries) {
          testWidgets(entry.key, (tester) async {
            final (state, screen) = entry.value;
            await _pump(
              tester,
              MultiBlocProvider(
                providers: [
                  BlocProvider<ParksBloc>.value(value: parksBlocWith(state)),
                  BlocProvider<VisitsBloc>.value(
                    value: visitsBlocWith(
                      VisitsState.loaded(visits: [fullVisit()]),
                    ),
                  ),
                  BlocProvider<RankingBloc>.value(
                    value: rankingBlocWith(rankedOf(['zion'])),
                  ),
                  BlocProvider<ParkPlansBloc>.value(
                    value: plansBlocWith(plannedOf()),
                  ),
                ],
                child: screen,
              ),
              scale: 2,
              direction: direction,
            );
            expect(tester.takeException(), isNull, reason: 'no overflow');
            expect(_unlocalized(tester), isEmpty);
          });
        }

        testWidgets('SettingsPage', (tester) async {
          final settings = _MockSettingsBloc();
          whenListen(
            settings,
            const Stream<SettingsState>.empty(),
            initialState: const SettingsState.ready(AppSettings.defaults),
          );
          final offline = _MockOfflineBloc();
          whenListen(
            offline,
            const Stream<OfflineDataState>.empty(),
            initialState: const OfflineDataState.idle(),
          );
          await _pump(
            tester,
            MultiBlocProvider(
              providers: [
                BlocProvider<SettingsBloc>.value(value: settings),
                BlocProvider<OfflineDataBloc>.value(value: offline),
              ],
              child: const SettingsPage(),
            ),
            scale: 2,
            direction: direction,
          );
          expect(tester.takeException(), isNull, reason: 'no overflow');
          expect(_unlocalized(tester), isEmpty);
        });
      });
    }
  });
}

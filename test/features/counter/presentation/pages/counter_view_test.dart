import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/domain/value_objects/counter_value.dart';
import 'package:template/features/counter/presentation/bloc/counter_bloc.dart';
import 'package:template/features/counter/presentation/pages/counter_view.dart';
import 'package:template/theme/app_theme.dart';

import '../../../../helpers/fixtures.dart';
import '../../../../helpers/pump_app.dart';

class _MockCounterBloc extends MockBloc<CounterEvent, CounterState>
    implements CounterBloc;

void main() {
  late _MockCounterBloc bloc;

  setUp(() => bloc = _MockCounterBloc());

  Future<void> pumpView(
    WidgetTester tester,
    CounterState state, {
    ThemeData? theme,
    Locale locale = const Locale('en'),
  }) {
    when(() => bloc.state).thenReturn(state);
    return tester.pumpApp(
      BlocProvider<CounterBloc>.value(value: bloc, child: const CounterView()),
      theme: theme,
      locale: locale,
    );
  }

  Finder iconButton(IconData icon) => find.widgetWithIcon(IconButton, icon);

  testWidgets('shows a labelled progress indicator while loading', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpView(tester, const CounterState.loading());
    expect(find.bySemanticsLabel('Loading'), findsOneWidget);
    semantics.dispose();
  });

  group('loaded', () {
    testWidgets('shows the value with a screen-reader label', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpView(tester, CounterState.loaded(counterOf(5)));
      expect(find.text('5'), findsOneWidget);
      expect(find.bySemanticsLabel('Current value: 5'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('buttons dispatch events', (tester) async {
      await pumpView(tester, CounterState.loaded(counterOf(5)));
      await tester.tap(iconButton(Icons.add));
      await tester.tap(iconButton(Icons.remove));
      verify(() => bloc.add(const CounterEvent.incrementPressed())).called(1);
      verify(() => bloc.add(const CounterEvent.decrementPressed())).called(1);
    });

    testWidgets('decrease is disabled at the minimum', (tester) async {
      await pumpView(tester, CounterState.loaded(counterOf(0)));
      expect(
        tester.widget<IconButton>(iconButton(Icons.remove)).onPressed,
        isNull,
      );
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      verifyNever(() => bloc.add(const CounterEvent.decrementPressed()));
    });

    testWidgets('increase is disabled at the maximum', (tester) async {
      await pumpView(tester, CounterState.loaded(counterOf(CounterValue.max)));
      expect(
        tester.widget<IconButton>(iconButton(Icons.add)).onPressed,
        isNull,
      );
    });

    testWidgets('arrow keys change the value', (tester) async {
      await pumpView(tester, CounterState.loaded(counterOf(5)));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      verify(() => bloc.add(const CounterEvent.incrementPressed())).called(1);
      verify(() => bloc.add(const CounterEvent.decrementPressed())).called(1);
    });

    testWidgets('formats numbers for the locale', (tester) async {
      await pumpView(tester, CounterState.loaded(counterOf(12345)));
      expect(find.text('12,345'), findsOneWidget);

      await pumpView(
        tester,
        CounterState.loaded(counterOf(12345)),
        locale: const Locale('es'),
      );
      await tester.pumpAndSettle();
      expect(find.text('12.345'), findsOneWidget);
      expect(find.text('Contador'), findsOneWidget);
    });
  });

  testWidgets('no keyboard hint on platforms without a keyboard', (
    tester,
  ) async {
    debugDefaultTargetPlatformOverride = TargetPlatform.fuchsia;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final semantics = tester.ensureSemantics();
    await pumpView(tester, CounterState.loaded(counterOf(5)));
    expect(
      tester.getSemantics(find.bySemanticsLabel('Current value: 5')).hint,
      isEmpty,
    );
    semantics.dispose();
  });

  group('error', () {
    testWidgets('shows a localized message and retries', (tester) async {
      await pumpView(
        tester,
        const CounterState.error(CounterFailure.storage()),
      );
      expect(
        find.text("Couldn't access saved data. Please try again."),
        findsOneWidget,
      );
      await tester.tap(find.text('Try again'));
      verify(() => bloc.add(const CounterEvent.started())).called(1);
    });
  });

  group('accessibility guidelines', () {
    final states = <String, CounterState>{
      'loaded': CounterState.loaded(counterOf(5)),
      'error': const CounterState.error(CounterFailure.storage()),
    };
    final themes = <String, ThemeData>{
      'light': AppTheme.light(),
      'dark': AppTheme.dark(),
    };

    for (final MapEntry(key: stateName, value: state) in states.entries) {
      for (final MapEntry(key: themeName, value: theme) in themes.entries) {
        testWidgets('$stateName / $themeName meets guidelines', (tester) async {
          final semantics = tester.ensureSemantics();
          await pumpView(tester, state, theme: theme);
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
          semantics.dispose();
        });
      }
    }
  });
}

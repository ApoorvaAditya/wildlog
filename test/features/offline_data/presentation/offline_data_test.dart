import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoAlertDialog;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/contour_backdrop.dart';
import 'package:wildlog/features/offline_data/application/clear_offline_data.dart';
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wildlog/features/offline_data/presentation/widgets/offline_data_section.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../helpers/pump_app.dart';

class _MockClear extends Mock implements ClearOfflineData;

class _MockBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

void main() {
  group('OfflineDataBloc', () {
    late _MockClear clear;

    setUp(() {
      clear = _MockClear();
      registerFallbackValue(const NoParams());
    });

    blocTest<OfflineDataBloc, OfflineDataState>(
      'clearing succeeds: [clearing, cleared]',
      setUp: () =>
          when(() => clear(any())).thenAnswer((_) async => right(unit)),
      build: () => OfflineDataBloc(clear),
      act: (bloc) => bloc.add(const OfflineDataEvent.clearPressed()),
      expect: () => const [
        OfflineDataState.clearing(),
        OfflineDataState.cleared(),
      ],
    );

    blocTest<OfflineDataBloc, OfflineDataState>(
      'a failure is reported: [clearing, failed]',
      setUp: () =>
          when(() => clear(any()))
              .thenAnswer((_) async => left(const ErasureFailure.incomplete())),
      build: () => OfflineDataBloc(clear),
      act: (bloc) => bloc.add(const OfflineDataEvent.clearPressed()),
      expect: () => const [
        OfflineDataState.clearing(),
        OfflineDataState.failed(),
      ],
    );
  });

  group('OfflineDataSection', () {
    late _MockBloc bloc;

    setUpAll(
      () => registerFallbackValue(const OfflineDataEvent.clearPressed()),
    );

    setUp(() => bloc = _MockBloc());

    Future<void> pump(
      WidgetTester tester,
      OfflineDataState state, {
      Stream<OfflineDataState>? stream,
      ThemeData? theme,
    }) {
      whenListen(
        bloc,
        stream ?? const Stream<OfflineDataState>.empty(),
        initialState: state,
      );
      return tester.pumpApp(
        // The ground the app draws behind its transparent scaffolds.
        ContourBackdrop(
          child: Scaffold(
            body: BlocProvider<OfflineDataBloc>.value(
              value: bloc,
              child: const OfflineDataSection(),
            ),
          ),
        ),
        theme: theme,
      );
    }

    testWidgets('explains the data and asks the bloc to clear it', (
      tester,
    ) async {
      await pump(tester, const OfflineDataState.idle());
      expect(find.textContaining('Saved copies let the app'), findsOneWidget);
      await tester.tap(find.text('Clear offline data'));
      verify(() => bloc.add(const OfflineDataEvent.clearPressed())).called(1);
    });

    testWidgets('the button is disabled, not hidden, while clearing', (
      tester,
    ) async {
      await pump(tester, const OfflineDataState.clearing());
      await tester.tap(find.text('Clear offline data'));
      verifyNever(() => bloc.add(any()));
      expect(find.text('Clear offline data'), findsOneWidget);
    });

    testWidgets('screen readers hear a button that is off while clearing', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await pump(tester, const OfflineDataState.clearing());
      expect(
        tester.getSemantics(find.text('Clear offline data')),
        isSemantics(isButton: true, hasEnabledState: true, isEnabled: false),
      );
      semantics.dispose();
    });

    testWidgets('tells the user in an alert on iOS', (tester) async {
      await pump(
        tester,
        const OfflineDataState.idle(),
        stream: Stream.value(const OfflineDataState.cleared()),
        theme: ThemeData(platform: TargetPlatform.iOS),
      );
      await tester.pumpAndSettle();
      expect(find.byType(CupertinoAlertDialog), findsOneWidget);
      expect(find.text('Offline data cleared.'), findsOneWidget);
    });

    testWidgets('tells the user when it worked', (tester) async {
      await pump(
        tester,
        const OfflineDataState.idle(),
        stream: Stream.value(const OfflineDataState.cleared()),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Offline data cleared.'), findsOneWidget);
    });

    testWidgets('tells the user when it failed', (tester) async {
      await pump(
        tester,
        const OfflineDataState.idle(),
        stream: Stream.value(const OfflineDataState.failed()),
      );
      await tester.pump();
      expect(
        find.textContaining("Couldn't clear all offline data"),
        findsOneWidget,
      );
    });

    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('meets accessibility guidelines ($name)', (tester) async {
        final semantics = tester.ensureSemantics();
        await pump(tester, const OfflineDataState.idle(), theme: theme);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        semantics.dispose();
      });
    }
  });
}

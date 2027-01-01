import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wildlog/design_system/grouped_list.dart';
import 'package:wildlog/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:wildlog/features/settings/domain/entities/app_settings.dart';
import 'package:wildlog/features/settings/domain/failures/settings_failure.dart';
import 'package:wildlog/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:wildlog/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:wildlog/features/settings/presentation/pages/settings_page.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../../helpers/pump_app.dart';
import '../../helpers.dart';

class _MockSettingsBloc extends MockBloc<SettingsEvent, SettingsState>
    implements SettingsBloc;

class _MockOfflineBloc extends MockBloc<OfflineDataEvent, OfflineDataState>
    implements OfflineDataBloc;

OfflineDataBloc _idleOfflineBloc() {
  final bloc = _MockOfflineBloc();
  whenListen(
    bloc,
    const Stream<OfflineDataState>.empty(),
    initialState: const OfflineDataState.idle(),
  );
  return bloc;
}

void main() {
  late _MockSettingsBloc bloc;

  setUp(() => bloc = _MockSettingsBloc());

  Future<void> pump(
    WidgetTester tester,
    SettingsState state, {
    Stream<SettingsState>? stream,
    ThemeData? theme,
  }) {
    whenListen(
      bloc,
      stream ?? const Stream<SettingsState>.empty(),
      initialState: state,
    );
    return tester.pumpApp(
      MultiBlocProvider(
        providers: [
          BlocProvider<SettingsBloc>.value(value: bloc),
          BlocProvider<OfflineDataBloc>.value(value: _idleOfflineBloc()),
        ],
        child: const SettingsPage(),
      ),
      theme: theme,
    );
  }

  testWidgets('shows the language options with a heading, and no theme', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    expect(find.text('Theme'), findsNothing);
    expect(find.text('Dark'), findsNothing);
    expect(find.text('Language'), findsOneWidget);
    // Each language is named in itself.
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Language')),
      matchesSemantics(label: 'Language', isHeader: true),
    );
    semantics.dispose();
  });

  testWidgets('selecting options dispatches events', (tester) async {
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    await tester.tap(find.text('Español'));

    verify(() => bloc.add(SettingsEvent.localeChanged(languageOf('es'))))
        .called(1);
  });

  testWidgets('reports a failure in a snack bar', (tester) async {
    await pump(
      tester,
      const SettingsState.ready(AppSettings.defaults),
      stream: Stream.value(
        const SettingsState.ready(
          AppSettings.defaults,
          failure: Some(SettingsFailure.storage()),
        ),
      ),
    );
    await tester.pump();
    expect(
      find.text("Couldn't save your settings. Please try again."),
      findsOneWidget,
    );
  });

  testWidgets('a bloc that returns to initial shows nothing and no error', (
    tester,
  ) async {
    await pump(
      tester,
      const SettingsState.ready(AppSettings.defaults),
      stream: Stream.value(const SettingsState.initial()),
    );
    await tester.pump();
    expect(find.byType(SnackBar), findsNothing);
    expect(find.text('Language'), findsNothing);
  });

  testWidgets('every settings failure has its own localized message', (
    tester,
  ) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final messages = const [
      SettingsFailure.storage(),
      SettingsFailure.corruptedData(),
    ].map((f) => f.message(l10n)).toList();
    expect(messages.toSet(), hasLength(2));
    expect(messages, everyElement(isNotEmpty));
  });

  testWidgets('the language that is on has the tick', (tester) async {
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    expect(find.byType(GroupedRow), findsNWidgets(4));
    expect(
      tester.getSemantics(find.text('Español')),
      isSemantics(isChecked: false, isInMutuallyExclusiveGroup: true),
    );
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('meets accessibility guidelines ($name)', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(
        tester,
        const SettingsState.ready(AppSettings.defaults),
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

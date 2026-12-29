import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/offline_data/presentation/bloc/offline_data_bloc.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';
import 'package:template/features/settings/presentation/bloc/settings_bloc.dart';
import 'package:template/features/settings/presentation/l10n/settings_presentation.dart';
import 'package:template/features/settings/presentation/pages/settings_page.dart';
import 'package:template/l10n/l10n.dart';
import 'package:template/theme/app_theme.dart';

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

  testWidgets('shows theme and language options with headings', (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    expect(find.text('Theme'), findsOneWidget);
    expect(find.text('Light'), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    // Each language is named in itself.
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Español'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('Theme')),
      matchesSemantics(label: 'Theme', isHeader: true),
    );
    semantics.dispose();
  });

  testWidgets('selecting options dispatches events', (tester) async {
    await pump(tester, const SettingsState.ready(AppSettings.defaults));

    await tester.tap(find.text('Dark'));
    await tester.tap(find.text('Español'));

    verify(
      () => bloc.add(const SettingsEvent.themeChanged(ThemePreference.dark)),
    ).called(1);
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
    expect(find.text('Theme'), findsNothing);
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

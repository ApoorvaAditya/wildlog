import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:template/features/settings/application/get_settings.dart';
import 'package:template/features/settings/application/update_locale_preference.dart';
import 'package:template/features/settings/application/update_theme_preference.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';
import 'package:template/features/settings/presentation/bloc/settings_bloc.dart';

import '../../helpers.dart';

class _MockGet extends Mock implements GetSettings;

class _MockTheme extends Mock implements UpdateThemePreference;

class _MockLocale extends Mock implements UpdateLocalePreference;

void main() {
  late _MockGet getSettings;
  late _MockTheme updateTheme;
  late _MockLocale updateLocale;

  final dark = AppSettings.defaults.copyWith(theme: ThemePreference.dark);

  setUp(() {
    getSettings = _MockGet();
    updateTheme = _MockTheme();
    updateLocale = _MockLocale();
  });

  SettingsBloc build() => SettingsBloc(getSettings, updateTheme, updateLocale);

  blocTest<SettingsBloc, SettingsState>(
    'started emits the loaded settings',
    setUp: () =>
        when(() => getSettings(const NoParams()))
            .thenAnswer((_) async => right(dark)),
    build: build,
    act: (bloc) => bloc.add(const SettingsEvent.started()),
    expect: () => [SettingsState.ready(dark)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'a failed load falls back to defaults and reports the failure',
    setUp: () => when(() => getSettings(const NoParams()))
        .thenAnswer((_) async => left(const SettingsFailure.corruptedData())),
    build: build,
    act: (bloc) => bloc.add(const SettingsEvent.started()),
    expect: () => const [
      SettingsState.ready(
        AppSettings.defaults,
        failure: Some(SettingsFailure.corruptedData()),
      ),
    ],
  );

  blocTest<SettingsBloc, SettingsState>(
    'themeChanged emits the updated settings',
    setUp: () =>
        when(() => updateTheme(ThemePreference.dark))
            .thenAnswer((_) async => right(dark)),
    build: build,
    seed: () => const SettingsState.ready(AppSettings.defaults),
    act: (bloc) =>
        bloc.add(const SettingsEvent.themeChanged(ThemePreference.dark)),
    expect: () => [SettingsState.ready(dark)],
  );

  blocTest<SettingsBloc, SettingsState>(
    'a failed change keeps the previous settings and reports the failure',
    setUp: () =>
        when(() => updateLocale(languageOf('es')))
            .thenAnswer((_) async => left(const SettingsFailure.storage())),
    build: build,
    seed: () => SettingsState.ready(dark),
    act: (bloc) => bloc.add(SettingsEvent.localeChanged(languageOf('es'))),
    expect: () => [
      SettingsState.ready(dark, failure: const Some(SettingsFailure.storage())),
    ],
  );
}

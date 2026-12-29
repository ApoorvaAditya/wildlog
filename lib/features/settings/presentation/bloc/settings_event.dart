part of 'settings_bloc.dart';

/// Inputs to [SettingsBloc].
@freezed
sealed class SettingsEvent with _$SettingsEvent {
  /// Load the saved settings.
  const factory started() = SettingsStarted;

  /// The user picked a [theme].
  const factory themeChanged(ThemePreference theme) = SettingsThemeChanged;

  /// The user picked a [locale].
  const factory localeChanged(LocalePreference locale) = SettingsLocaleChanged;
}

import 'package:material_ui/material_ui.dart';
import 'package:template/features/settings/domain/failures/settings_failure.dart';
import 'package:template/features/settings/domain/value_objects/app_language.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';
import 'package:template/l10n/l10n.dart';

/// Flutter-side mapping of [ThemePreference].
extension ThemePreferencePresentation on ThemePreference {
  /// The matching [ThemeMode].
  ThemeMode get themeMode => switch (this) {
    ThemePreference.system => ThemeMode.system,
    ThemePreference.light => ThemeMode.light,
    ThemePreference.dark => ThemeMode.dark,
  };

  /// Localized label.
  String label(AppLocalizations l10n) => switch (this) {
    ThemePreference.system => l10n.settingsThemeSystem,
    ThemePreference.light => l10n.settingsThemeLight,
    ThemePreference.dark => l10n.settingsThemeDark,
  };
}

/// Flutter-side mapping of [LocalePreference].
extension LocalePreferencePresentation on LocalePreference {
  /// The locale to force, or `null` to follow the system.
  Locale? get locale => switch (this) {
    LocaleSystem() => null,
    LocaleLanguage(:final language) => language.locale,
  };
}

/// Flutter-side mapping of [AppLanguage].
extension AppLanguagePresentation on AppLanguage {
  /// The matching [Locale].
  Locale get locale => Locale(code);
}

/// Localized, user-facing text for [SettingsFailure].
extension SettingsFailureMessage on SettingsFailure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    SettingsStorageFailure() => l10n.settingsErrorStorage,
    SettingsCorruptedDataFailure() => l10n.settingsErrorCorruptedData,
  };
}

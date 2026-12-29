import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/value_objects/app_language.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';

part 'settings_model.freezed.dart';
part 'settings_model.g.dart';

/// Storage representation of [AppSettings]. Raw and unvalidated.
@freezed
abstract class SettingsModel with _$SettingsModel {
  /// Creates a model from raw fields. A `null` [languageCode] means "follow
  /// the system".
  const factory({required String theme, String? languageCode}) = _SettingsModel;

  const new _();

  /// Builds a model from domain [settings]. Cannot fail.
  factory fromDomain(AppSettings settings) => SettingsModel(
    theme: _themeToWire(settings.theme),
    languageCode: switch (settings.locale) {
      LocaleSystem() => null,
      LocaleLanguage(:final language) => language.code,
    },
  );

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) => _$SettingsModelFromJson(json);

  /// Validates the raw data. `None` when any field is invalid.
  Option<AppSettings> toDomain() => _themeFromWire(theme).flatMap(
    (theme) =>
        _locale().map((locale) => AppSettings(theme: theme, locale: locale)),
  );

  Option<LocalePreference> _locale() => switch (languageCode) {
    null => const Some(LocalePreference.system()),
    final String code => AppLanguage.fromCode(
      code,
    ).map(LocalePreference.language),
  };
}

// The stored spelling of each theme. Spelled out, not `Enum.name`: stored
// data must survive renaming the enum and obfuscated release builds. Pinned
// by `settings_domain_test.dart`; a new value cannot be added without
// choosing its spelling (exhaustive switch).
String _themeToWire(ThemePreference theme) => switch (theme) {
  ThemePreference.system => 'system',
  ThemePreference.light => 'light',
  ThemePreference.dark => 'dark',
};

Option<ThemePreference> _themeFromWire(String wire) => switch (wire) {
  'system' => const Some(ThemePreference.system),
  'light' => const Some(ThemePreference.light),
  'dark' => const Some(ThemePreference.dark),
  _ => const None(),
};

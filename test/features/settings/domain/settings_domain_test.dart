import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/features/settings/data/models/settings_model.dart';
import 'package:template/features/settings/domain/entities/app_settings.dart';
import 'package:template/features/settings/domain/value_objects/app_language.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';
import 'package:template/l10n/l10n.dart';

void main() {
  group('AppLanguage', () {
    test('matches the shipped translations exactly', () {
      expect(
        AppLanguage.values.map((l) => l.code).toSet(),
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
        reason:
            'Every AppLanguage needs an ARB file and every ARB file needs an '
            'AppLanguage value.',
      );
    });

    test('fromCode only knows shipped languages', () {
      expect(AppLanguage.fromCode('es'), const Some(AppLanguage.spanish));
      expect(AppLanguage.fromCode('fr'), const None());
      expect(AppLanguage.fromCode(''), const None());
    });
  });

  group('SettingsModel', () {
    test('round-trips every valid settings value', () {
      final locales = [
        const LocalePreference.system(),
        for (final language in AppLanguage.values)
          LocalePreference.language(language),
      ];
      for (final theme in ThemePreference.values) {
        for (final locale in locales) {
          final settings = AppSettings(theme: theme, locale: locale);
          expect(SettingsModel.fromDomain(settings).toDomain(), Some(settings));
        }
      }
    });

    test('decodes the documents written by released versions', () {
      // Pinned on-disk format. If this fails, existing users' settings would
      // be lost: add a migration instead of changing these strings.
      expect(
        SettingsModel.fromJson(const {'theme': 'dark', 'languageCode': 'es'})
            .toDomain(),
        const Some(
          AppSettings(
            theme: ThemePreference.dark,
            locale: LocalePreference.language(AppLanguage.spanish),
          ),
        ),
      );
      expect(SettingsModel.fromDomain(AppSettings.defaults).toJson(), {
        'theme': 'system',
        'languageCode': null,
      });
      for (final (theme, wire) in [
        (ThemePreference.system, 'system'),
        (ThemePreference.light, 'light'),
        (ThemePreference.dark, 'dark'),
      ]) {
        expect(
          SettingsModel.fromDomain(
            AppSettings(theme: theme, locale: const LocalePreference.system()),
          ).theme,
          wire,
        );
      }
    });

    test('invalid or unsupported stored values give None', () {
      expect(const SettingsModel(theme: 'neon').toDomain(), const None());
      expect(
        const SettingsModel(theme: 'dark', languageCode: 'fr').toDomain(),
        const None(),
      );
    });
  });
}

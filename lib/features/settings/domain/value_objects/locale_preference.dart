import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/settings/domain/value_objects/app_language.dart';

part 'locale_preference.freezed.dart';

/// Which language the user wants the app to use.
@freezed
sealed class LocalePreference with _$LocalePreference {
  /// Follow the operating system language.
  const factory system() = LocaleSystem;

  /// Always use [language].
  const factory language(AppLanguage language) = LocaleLanguage;
}

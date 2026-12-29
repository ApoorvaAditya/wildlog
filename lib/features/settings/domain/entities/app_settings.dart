import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';
import 'package:template/features/settings/domain/value_objects/theme_preference.dart';

part 'app_settings.freezed.dart';

/// The user's app-wide preferences.
@freezed
abstract class AppSettings with _$AppSettings {
  /// Creates settings from already-valid parts.
  const factory({
    required ThemePreference theme,
    required LocalePreference locale,
  }) = _AppSettings;

  /// Settings before the user changed anything: follow the system.
  static const AppSettings defaults = AppSettings(
    theme: ThemePreference.system,
    locale: LocalePreference.system(),
  );
}

import 'package:fpdart/fpdart.dart';

/// Every language the app ships a translation for.
///
/// A closed set: a preference for an untranslated language cannot be
/// represented. Adding a language means adding a value here *and* an ARB
/// file; a test fails if the two drift apart.
enum AppLanguage {
  /// English.
  english('en'),

  /// Spanish.
  spanish('es');

  new(this.code);

  /// ISO 639-1 language code.
  final String code;

  /// The language with [code], or `None` when the app does not ship it.
  static Option<AppLanguage> fromCode(String code) =>
      Option.fromNullable(_byCode[code]);

  static final Map<String, AppLanguage> _byCode = {
    for (final language in values) language.code: language,
  };
}

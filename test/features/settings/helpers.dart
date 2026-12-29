import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/features/settings/domain/value_objects/app_language.dart';
import 'package:template/features/settings/domain/value_objects/locale_preference.dart';

/// A [LocalePreference] forcing the shipped language with [code]; fails the
/// test if the app does not ship it.
LocalePreference languageOf(String code) => LocalePreference.language(
  AppLanguage.fromCode(code).getOrElse(() => fail('Unsupported: $code')),
);

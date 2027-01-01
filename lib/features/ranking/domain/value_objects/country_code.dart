import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

part 'country_code.freezed.dart';

/// Always-valid ISO 3166-1 alpha-2 code, such as `US`: which country a
/// ranking is of. The country's name is data of the park files, not of the
/// user's ranking, so it is not kept.
@Freezed(copyWith: false)
abstract class CountryCode with _$CountryCode {
  const new _();

  const factory _internal(String value) = _CountryCode;

  static final RegExp _pattern = RegExp(r'^[A-Z]{2}$');

  /// The code of [country], which is valid already.
  // Not a constructor: a validated type has no public one with arguments.
  // ignore: prefer_constructors_over_static_methods
  static CountryCode of(Country country) => CountryCode._internal(country.code);

  /// Validates [input].
  static Either<ValueFailure<String>, CountryCode> create(String input) =>
      _pattern.hasMatch(input)
      ? right(CountryCode._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

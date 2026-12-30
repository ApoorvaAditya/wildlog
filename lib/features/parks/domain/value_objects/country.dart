import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'country.freezed.dart';

/// Always-valid country the app has parks for, as listed in the parks index
/// file. Adding a country is a data change: a new entry in the index and its
/// own park file.
@Freezed(copyWith: false)
abstract class Country with _$Country {
  const new _();

  const factory _internal({required String code, required String name}) =
      _Country;

  static final RegExp _code = RegExp(r'^[A-Z]{2}$');

  /// Longest name accepted.
  static const int maxNameLength = 80;

  /// Validates [code], an ISO 3166-1 alpha-2 code such as `US`, and [name],
  /// the country's English name as the data file writes it (trimmed, 1 to
  /// [maxNameLength] characters).
  static Either<ValueFailure<String>, Country> create({
    required String code,
    required String name,
  }) {
    final trimmed = name.trim();
    if (!_code.hasMatch(code)) {
      return left(ValueFailure.invalidFormat(failedValue: code));
    }
    if (trimmed.isEmpty || trimmed.length > maxNameLength) {
      return left(ValueFailure.invalidFormat(failedValue: name));
    }
    return right(Country._internal(code: code, name: trimmed));
  }
}

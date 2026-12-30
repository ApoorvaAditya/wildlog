import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

part 'region_code.freezed.dart';

/// Always-valid region a park lies in: an ISO 3166-2 code such as `US-UT`,
/// for a state, province or territory of its country.
@Freezed(copyWith: false)
abstract class RegionCode with _$RegionCode {
  const new _();

  const factory _internal(String value) = _RegionCode;

  static final RegExp _pattern = RegExp(r'^([A-Z]{2})-([A-Z0-9]{1,3})$');

  /// Validates [input]: an ISO 3166-2 code of a region of [country].
  static Either<ValueFailure<String>, RegionCode> create(
    String input,
    Country country,
  ) => switch (_pattern.firstMatch(input)?.group(1)) {
    final String prefix when prefix == country.code => right(
      RegionCode._internal(input),
    ),
    _ => left(ValueFailure.invalidFormat(failedValue: input)),
  };

  /// The part after the country, such as `UT`: how the region is written
  /// next to a park name.
  String get local => value.substring(value.indexOf('-') + 1);
}

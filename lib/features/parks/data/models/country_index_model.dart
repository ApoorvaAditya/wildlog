import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

part 'country_index_model.freezed.dart';
part 'country_index_model.g.dart';

/// The parks index file (`assets/parks/index.json`): which countries have a
/// park file. Raw and unvalidated.
@freezed
abstract class CountryIndexModel with _$CountryIndexModel {
  /// Creates a model from raw fields.
  // freezed copies this onto the generated class.
  // ignore: invalid_annotation_target
  @JsonSerializable(explicitToJson: true)
  const factory({
    required int schemaVersion,
    required List<CountryEntryModel> countries,
  }) = _CountryIndexModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$CountryIndexModelFromJson(json);

  /// The newest file format this app understands.
  static const int supportedSchemaVersion = 1;

  /// The valid countries, in file order, each once. An invalid entry is left
  /// out; [invalidCodes] names it. `None` when the file is of a newer format
  /// or lists no valid country.
  Option<NonEmptyList<Country>> toDomain() {
    if (schemaVersion > supportedSchemaVersion) return const None();
    final seen = <String>{};
    return NonEmptyList.fromList([
      for (final entry in countries)
        if (entry.toDomain() case Some(value: final country)
            when seen.add(country.code))
          country,
    ]);
  }

  /// The codes, as written, of entries that [toDomain] leaves out.
  List<String> get invalidCodes => [
    for (final entry in countries)
      if (entry.toDomain().isNone()) entry.code,
  ];
}

/// One country of the index.
@freezed
abstract class CountryEntryModel with _$CountryEntryModel {
  /// Creates a model from raw fields.
  const factory({required String code, required String name}) =
      _CountryEntryModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$CountryEntryModelFromJson(json);

  /// The country, or `None` when a field is invalid.
  Option<Country> toDomain() =>
      Country.create(code: code, name: name).toOption();
}

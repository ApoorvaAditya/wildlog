import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

part 'park_catalog_model.freezed.dart';
part 'park_catalog_model.g.dart';

/// A park data file (`assets/parks/<country>.json`), raw and unvalidated.
@freezed
abstract class ParkCatalogModel with _$ParkCatalogModel {
  /// Creates a model from raw fields.
  const factory({
    required int schemaVersion,
    required String country,
    required List<ParkModel> parks,
  }) = _ParkCatalogModel;

  const new _();

  /// Decodes a model from JSON.
  factory fromJson(Map<String, dynamic> json) =>
      _$ParkCatalogModelFromJson(json);

  /// The newest file format this app understands.
  static const int supportedSchemaVersion = 1;

  /// The valid parks, sorted by name. A park with an invalid field is left
  /// out rather than hiding all the others; [invalidParkIds] names them.
  ///
  /// `None` when the file is of a newer format, names an unknown country or
  /// holds no valid park.
  Option<ParkCatalog> toDomain() {
    if (schemaVersion > supportedSchemaVersion) return const None();
    return Country.fromCode(country).flatMap(
      (country) =>
          NonEmptyList.fromList(_validParks(country))
              .map((parks) => ParkCatalog(country: country, parks: parks)),
    );
  }

  /// The ids, as written, of parks that [toDomain] leaves out.
  List<String> get invalidParkIds => switch (Country.fromCode(country)) {
    Some(value: final country) => [
      for (final park in parks)
        if (park.toDomain(country).isNone()) park.id,
    ],
    None() => [for (final park in parks) park.id],
  };

  List<Park> _validParks(Country country) =>
      [for (final model in parks) ?model.toDomain(country).toNullable()]
        ..sort((a, b) => a.name.value.compareTo(b.name.value));
}

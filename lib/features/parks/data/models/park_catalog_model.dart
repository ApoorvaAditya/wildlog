import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/data/models/park_model.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/entities/park_catalog.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

part 'park_catalog_model.freezed.dart';
part 'park_catalog_model.g.dart';

/// A country's park data file (`assets/parks/<code>.json`), raw and
/// unvalidated.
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

  /// The newest file format this app understands. Version 2 made regions
  /// ISO 3166-2 codes and park ids in other data a map of sources.
  static const int supportedSchemaVersion = 2;

  /// The valid parks of [expected], sorted by name. A park with an invalid
  /// field is left out rather than hiding all the others; [invalidParkIds]
  /// names them.
  ///
  /// `None` when the file is of an older or newer format, is for another
  /// country or holds no valid park.
  Option<ParkCatalog> toDomain(Country expected) {
    if (schemaVersion != supportedSchemaVersion || country != expected.code) {
      return const None();
    }
    return NonEmptyList.fromList(_validParks(expected))
        .map((parks) => ParkCatalog(country: expected, parks: parks));
  }

  /// The ids, as written, of parks of [expected] that [toDomain] leaves out.
  List<String> invalidParkIds(Country expected) => [
    for (final park in parks)
      if (park.toDomain(expected).isNone()) park.id,
  ];

  List<Park> _validParks(Country country) =>
      [for (final model in parks) ?model.toDomain(country).toNullable()]..sort(
        (a, b) =>
            SearchText.of(a.name.value).compareTo(SearchText.of(b.name.value)),
      );
}

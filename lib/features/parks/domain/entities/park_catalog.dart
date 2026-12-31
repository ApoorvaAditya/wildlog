import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';

part 'park_catalog.freezed.dart';

/// Every park of one [country], sorted by name. Never empty.
@freezed
abstract class ParkCatalog with _$ParkCatalog {
  /// Creates a catalog from already-validated parks.
  const factory({required Country country, required NonEmptyList<Park> parks}) =
      _ParkCatalog;

  const new _();

  /// The park with [id], or `None`.
  Option<Park> byId(ParkId id) =>
      Option.fromNullable(parks.items.where((p) => p.id == id).firstOrNull);
}

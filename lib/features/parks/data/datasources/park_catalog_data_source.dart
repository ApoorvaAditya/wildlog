import 'package:fpdart/fpdart.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

/// Where the park data file of a country comes from. Never throws.
abstract interface class ParkCatalogDataSource {
  /// The data file of [country]; `None` when it cannot be read or decoded.
  Future<Option<ParkCatalogModel>> getCatalog(Country country);
}

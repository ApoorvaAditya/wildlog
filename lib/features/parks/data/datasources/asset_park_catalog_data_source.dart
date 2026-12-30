import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/data/datasources/park_catalog_data_source.dart';
import 'package:wildlog/features/parks/data/models/country_index_model.dart';
import 'package:wildlog/features/parks/data/models/park_catalog_model.dart';
import 'package:wildlog/features/parks/domain/value_objects/country.dart';

/// [ParkCatalogDataSource] that reads the data file bundled with the app,
/// `assets/parks/index.json` and `assets/parks/<country code>.json`.
@LazySingleton(as: ParkCatalogDataSource)
final class AssetParkCatalogDataSource implements ParkCatalogDataSource {
  /// Creates the data source on top of [_assets].
  const new(this._assets);

  final AssetReader _assets;

  /// The asset key of the index of countries.
  static const String indexKey = 'assets/parks/index.json';

  /// The asset key of [country]'s data file.
  static String assetKeyOf(Country country) =>
      'assets/parks/${country.code.toLowerCase()}.json';

  @override
  Future<Option<CountryIndexModel>> getIndex() async =>
      (await _assets.readText(indexKey))
          .flatMap((raw) => decodeJsonModel(raw, CountryIndexModel.fromJson));

  @override
  Future<Option<ParkCatalogModel>> getCatalog(Country country) async =>
      (await _assets.readText(assetKeyOf(country)))
          .flatMap((raw) => decodeJsonModel(raw, ParkCatalogModel.fromJson));
}

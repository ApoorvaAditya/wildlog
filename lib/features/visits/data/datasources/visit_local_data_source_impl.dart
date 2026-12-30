import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/visits/data/datasources/visit_local_data_source.dart';
import 'package:wildlog/features/visits/data/models/visit_store_model.dart';
import 'package:wildlog/features/visits/data/visits_data_module.dart';

/// [VisitLocalDataSource] that keeps every visit in one JSON value in the
/// visits feature's own [KeyValueStorage].
@LazySingleton(as: VisitLocalDataSource)
final class VisitLocalDataSourceImpl implements VisitLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(visitStorage) this._storage);

  final KeyValueStorage _storage;

  /// The key the visits are stored under. Pinned by a test: it is on disk.
  static const String key = 'visits';

  @override
  Future<Either<StorageFailure, VisitStoreModel>> getVisits() async =>
      (await _storage.read(key)).flatMap(
        (stored) => switch (stored) {
          None() => right(VisitStoreModel.empty),
          Some(value: final raw) => decodeJsonModel(
            raw,
            VisitStoreModel.fromJson,
          ).match(() => left(const StorageFailure.corrupted()), right),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> saveVisits(VisitStoreModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}

import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/parks/data/datasources/park_progress_local_data_source.dart';
import 'package:wildlog/features/parks/data/models/park_progress_model.dart';
import 'package:wildlog/features/parks/data/parks_data_module.dart';

/// [ParkProgressLocalDataSource] that keeps every status as one JSON value
/// in the parks feature's own [KeyValueStorage].
@LazySingleton(as: ParkProgressLocalDataSource)
final class ParkProgressLocalDataSourceImpl
    implements ParkProgressLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(parkStatusStorage) this._storage);

  final KeyValueStorage _storage;

  /// The key the statuses are stored under. Pinned by a test: it is on disk.
  static const String key = 'statuses';

  @override
  Future<Either<StorageFailure, Option<ParkProgressModel>>>
  getProgress() async => (await _storage.read(key)).flatMap(
    (stored) => switch (stored) {
      None() => right(const None()),
      Some(value: final raw) =>
        decodeJsonModel(raw, ParkProgressModel.fromJson).match(
          () => left(const StorageFailure.corrupted()),
          (model) => right(Some(model)),
        ),
    },
  );

  @override
  Future<Either<StorageFailure, Unit>> saveProgress(ParkProgressModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}

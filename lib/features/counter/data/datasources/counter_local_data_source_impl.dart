import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/counter/data/counter_data_module.dart';
import 'package:template/features/counter/data/datasources/counter_local_data_source.dart';
import 'package:template/features/counter/data/models/counter_model.dart';

/// [CounterLocalDataSource] that stores each counter as JSON in the counter
/// feature's own [KeyValueStorage]. Knows nothing about the storage
/// technology.
@LazySingleton(as: CounterLocalDataSource)
final class CounterLocalDataSourceImpl implements CounterLocalDataSource {
  /// Creates the data source on top of the counter feature's [_storage].
  new(@Named(counterStorage) this._storage);

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<CounterModel>>> getCounter(
    String id,
  ) async => (await _storage.read(id)).flatMap(
    (stored) => switch (stored) {
      None() => right(const None()),
      Some(value: final raw) =>
        decodeJsonModel(raw, CounterModel.fromJson).match(
          () => left(const StorageFailure.corrupted()),
          (model) => right(Some(model)),
        ),
    },
  );

  @override
  Future<Either<StorageFailure, Unit>> saveCounter(CounterModel model) =>
      _storage.write(model.id, jsonEncode(model.toJson()));
}

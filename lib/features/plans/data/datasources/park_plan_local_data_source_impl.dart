import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wildlog/features/plans/data/datasources/park_plan_local_data_source.dart';
import 'package:wildlog/features/plans/data/models/park_plan_store_model.dart';
import 'package:wildlog/features/plans/data/park_plans_data_module.dart';

/// [ParkPlanLocalDataSource] that keeps every plan in one JSON value in the
/// plans feature's own [KeyValueStorage].
@LazySingleton(as: ParkPlanLocalDataSource)
final class ParkPlanLocalDataSourceImpl implements ParkPlanLocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  new(@Named(parkPlansStorage) this._storage);

  final KeyValueStorage _storage;

  /// The key the plans are stored under. Pinned by a test: it is on disk.
  static const String key = 'plans';

  @override
  Future<Either<StorageFailure, Option<ParkPlanStoreModel>>> getPlans() async =>
      (await _storage.read(key)).flatMap(
        (stored) => switch (stored) {
          None() => right(const None()),
          Some(value: final raw) =>
            decodeJsonModel(raw, ParkPlanStoreModel.fromJson).match(
              () => left(const StorageFailure.corrupted()),
              (model) => right(Some(model)),
            ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> savePlans(ParkPlanStoreModel model) =>
      _storage.write(key, jsonEncode(model.toJson()));
}

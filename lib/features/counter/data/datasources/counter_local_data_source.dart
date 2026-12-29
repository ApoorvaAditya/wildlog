import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:template/features/counter/data/models/counter_model.dart';

/// Local storage contract for counters. Never throws: every problem is a
/// [StorageFailure].
abstract interface class CounterLocalDataSource {
  /// The stored counter with [id], `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<CounterModel>>> getCounter(String id);

  /// Stores [model], replacing any previous value with the same id.
  @useResult
  Future<Either<StorageFailure, Unit>> saveCounter(CounterModel model);
}

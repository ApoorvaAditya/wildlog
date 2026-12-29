import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';

/// Persistence contract for counters.
///
/// Lives in the domain layer and knows nothing about storage technology.
/// Implementations must never throw: every error is returned as a
/// [CounterFailure] on the left side of the `Either`.
abstract interface class ICounterRepository {
  /// The saved counter, or [Counter.initial] when nothing is saved yet.
  @useResult
  Future<Either<CounterFailure, Counter>> getCounter();

  /// Persists [counter].
  @useResult
  Future<Either<CounterFailure, Unit>> saveCounter(Counter counter);
}

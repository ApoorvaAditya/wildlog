import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/domain/repositories/i_counter_repository.dart';
import 'package:template/features/counter/domain/value_objects/counter_value.dart';

/// Loads the counter, applies [transform] to its value and saves the result.
///
/// Short-circuits on the first failure; never throws.
Future<Either<CounterFailure, Counter>> updateCounter(
  ICounterRepository repository,
  Either<ValueFailure<int>, CounterValue> Function(CounterValue value)
  transform,
) => TaskEither<CounterFailure, Counter>(repository.getCounter)
    .flatMap(
      (counter) => TaskEither.fromEither(
        transform(counter.value)
            .mapLeft(CounterFailure.invalidValue)
            .map((value) => counter.copyWith(value: value)),
      ),
    )
    .flatMap(
      (updated) => TaskEither<CounterFailure, Unit>(
        () => repository.saveCounter(updated),
      ).map((_) => updated),
    )
    .run();

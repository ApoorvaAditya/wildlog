import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:template/features/counter/data/datasources/counter_local_data_source.dart';
import 'package:template/features/counter/data/models/counter_model.dart';
import 'package:template/features/counter/domain/entities/counter.dart';
import 'package:template/features/counter/domain/failures/counter_failure.dart';
import 'package:template/features/counter/domain/repositories/i_counter_repository.dart';
import 'package:template/features/counter/domain/value_objects/counter_id.dart';

/// [ICounterRepository] backed by a [CounterLocalDataSource].
///
/// The data source never throws, so this maps its `StorageFailure`s (and
/// stored data that is not a valid counter) to a [CounterFailure], logging
/// each.
@LazySingleton(as: ICounterRepository)
final class CounterRepositoryImpl implements ICounterRepository {
  /// Creates the repository.
  new(this._localDataSource, this._logger);

  final CounterLocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<CounterFailure, Counter>> getCounter() async {
    final stored = await _localDataSource.getCounter(CounterId.primary.value);
    return stored
        .mapLeft((failure) {
          _logger.error('Failed to read counter: $failure');
          return _failureOf(failure);
        })
        .flatMap(
          (model) => model.match<Either<CounterFailure, Counter>>(
            () => right(Counter.initial()),
            (model) => model.toDomain().toEither(() {
              _logger.warning('Stored counter is invalid: $model');
              return const CounterFailure.corruptedData();
            }),
          ),
        );
  }

  @override
  Future<Either<CounterFailure, Unit>> saveCounter(Counter counter) async =>
      (await _localDataSource.saveCounter(CounterModel.fromDomain(counter)))
          .mapLeft((failure) {
            _logger.error('Failed to save counter: $failure');
            return _failureOf(failure);
          });

  static CounterFailure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const CounterFailure.storage(),
    StorageCorrupted() => const CounterFailure.corruptedData(),
  };
}

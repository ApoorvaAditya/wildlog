import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/datasources/{{name.snakeCase()}}_local_data_source.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/models/{{name.snakeCase()}}_model.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/repositories/i_{{name.snakeCase()}}_repository.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';

/// [I{{name.pascalCase()}}Repository] backed by a [{{name.pascalCase()}}LocalDataSource]. The data source never
/// throws; this maps its `StorageFailure`s (and stored data that is not a
/// valid {{name.sentenceCase()}}) to a [{{name.pascalCase()}}Failure], logging each.
@LazySingleton(as: I{{name.pascalCase()}}Repository)
final class {{name.pascalCase()}}RepositoryImpl implements I{{name.pascalCase()}}Repository {
  /// Creates the repository.
  {{name.pascalCase()}}RepositoryImpl(this._localDataSource, this._logger);

  final {{name.pascalCase()}}LocalDataSource _localDataSource;
  final AppLogger _logger;

  @override
  Future<Either<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>> get{{name.pascalCase()}}() async =>
      (await _localDataSource.get{{name.pascalCase()}}({{name.pascalCase()}}Id.primary.value))
          .mapLeft((failure) {
            _logger.error('Failed to read {{name.sentenceCase()}}: $failure');
            return _failureOf(failure);
          })
          .flatMap(
            (model) => model.match<Either<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>>(
              () => right(const None()),
              (model) => model
                  .toDomain()
                  .toEither(() {
                    _logger.warning('Stored {{name.sentenceCase()}} is invalid: $model');
                    return const {{name.pascalCase()}}Failure.corruptedData();
                  })
                  .map(Some.new),
            ),
          );

  @override
  Future<Either<{{name.pascalCase()}}Failure, Unit>> save{{name.pascalCase()}}({{name.pascalCase()}} value) async =>
      (await _localDataSource.save{{name.pascalCase()}}(
        {{name.pascalCase()}}Model.fromDomain(value),
      )).mapLeft((failure) {
        _logger.error('Failed to save {{name.sentenceCase()}}: $failure');
        return _failureOf(failure);
      });

  static {{name.pascalCase()}}Failure _failureOf(StorageFailure failure) => switch (failure) {
    StorageUnavailable() => const {{name.pascalCase()}}Failure.storage(),
    StorageCorrupted() => const {{name.pascalCase()}}Failure.corruptedData(),
  };
}

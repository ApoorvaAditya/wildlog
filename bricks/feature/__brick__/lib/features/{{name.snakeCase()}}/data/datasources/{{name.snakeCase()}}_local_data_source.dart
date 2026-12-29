import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/models/{{name.snakeCase()}}_model.dart';

/// Local storage contract for [{{name.pascalCase()}}Model]s. Never throws: every problem is a
/// [StorageFailure].
abstract interface class {{name.pascalCase()}}LocalDataSource {
  /// The stored model with [id], `None` when nothing is stored, or
  /// `StorageFailure.corrupted` when what is stored cannot be understood.
  @useResult
  Future<Either<StorageFailure, Option<{{name.pascalCase()}}Model>>> get{{name.pascalCase()}}(String id);

  /// Stores [model], replacing any previous one with the same id.
  @useResult
  Future<Either<StorageFailure, Unit>> save{{name.pascalCase()}}({{name.pascalCase()}}Model model);
}

import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';

/// Persistence contract for [{{name.pascalCase()}}]. Never throws.
abstract interface class I{{name.pascalCase()}}Repository {
  /// The saved {{name.sentenceCase()}}, or `None` when nothing has been saved yet.
  @useResult
  Future<Either<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>> get{{name.pascalCase()}}();

  /// Persists [value].
  @useResult
  Future<Either<{{name.pascalCase()}}Failure, Unit>> save{{name.pascalCase()}}({{name.pascalCase()}} value);
}

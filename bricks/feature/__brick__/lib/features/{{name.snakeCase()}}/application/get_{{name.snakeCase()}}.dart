import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/repositories/i_{{name.snakeCase()}}_repository.dart';

/// Loads the saved {{name.sentenceCase()}}, if any.
@injectable
class Get{{name.pascalCase()}} implements UseCase<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>, NoParams> {
  /// Creates the use case on top of [_repository].
  const Get{{name.pascalCase()}}(this._repository);

  final I{{name.pascalCase()}}Repository _repository;

  @override
  Future<Either<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>> call(NoParams params) =>
      _repository.get{{name.pascalCase()}}();
}

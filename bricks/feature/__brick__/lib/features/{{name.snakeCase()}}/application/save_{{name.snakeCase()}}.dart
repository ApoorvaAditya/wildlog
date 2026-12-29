import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/repositories/i_{{name.snakeCase()}}_repository.dart';

/// Saves a {{name.sentenceCase()}} and returns it.
@injectable
class Save{{name.pascalCase()}} implements UseCase<{{name.pascalCase()}}Failure, {{name.pascalCase()}}, {{name.pascalCase()}}> {
  /// Creates the use case on top of [_repository].
  const Save{{name.pascalCase()}}(this._repository);

  final I{{name.pascalCase()}}Repository _repository;

  @override
  Future<Either<{{name.pascalCase()}}Failure, {{name.pascalCase()}}>> call({{name.pascalCase()}} params) async =>
      (await _repository.save{{name.pascalCase()}}(params)).map((_) => params);
}

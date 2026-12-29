import 'dart:convert';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/{{name.snakeCase()}}_data_module.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/datasources/{{name.snakeCase()}}_local_data_source.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/models/{{name.snakeCase()}}_model.dart';

/// JSON in the feature's own [KeyValueStorage].
@LazySingleton(as: {{name.pascalCase()}}LocalDataSource)
final class {{name.pascalCase()}}LocalDataSourceImpl implements {{name.pascalCase()}}LocalDataSource {
  /// Creates the data source on top of the feature's [_storage].
  {{name.pascalCase()}}LocalDataSourceImpl(@Named({{name.camelCase()}}Storage) this._storage);

  final KeyValueStorage _storage;

  @override
  Future<Either<StorageFailure, Option<{{name.pascalCase()}}Model>>> get{{name.pascalCase()}}(String id) async =>
      (await _storage.read(id)).flatMap(
        (stored) => switch (stored) {
          None() => right(const None()),
          Some(value: final raw) =>
            decodeJsonModel(raw, {{name.pascalCase()}}Model.fromJson).match(
              () => left(const StorageFailure.corrupted()),
              (model) => right(Some(model)),
            ),
        },
      );

  @override
  Future<Either<StorageFailure, Unit>> save{{name.pascalCase()}}({{name.pascalCase()}}Model model) =>
      _storage.write(model.id, jsonEncode(model.toJson()));
}

import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_title.dart';

part '{{name.snakeCase()}}_model.freezed.dart';
part '{{name.snakeCase()}}_model.g.dart';

/// Storage representation of [{{name.pascalCase()}}]. Raw and unvalidated.
@freezed
abstract class {{name.pascalCase()}}Model with _${{name.pascalCase()}}Model {
  /// Creates a model from raw fields.
  const factory {{name.pascalCase()}}Model({required String id, required String title}) =
      _{{name.pascalCase()}}Model;

  const {{name.pascalCase()}}Model._();

  /// Builds a model from a domain [value]. Cannot fail.
  factory {{name.pascalCase()}}Model.fromDomain({{name.pascalCase()}} value) =>
      {{name.pascalCase()}}Model(id: value.id.value, title: value.title.value);

  /// Decodes a model from JSON.
  factory {{name.pascalCase()}}Model.fromJson(Map<String, dynamic> json) =>
      _${{name.pascalCase()}}ModelFromJson(json);

  /// Validates the raw data. `None` when any field is invalid.
  Option<{{name.pascalCase()}}> toDomain() => {{name.pascalCase()}}Id.create(id).toOption().flatMap(
    (id) => {{name.pascalCase()}}Title.create(
      title,
    ).toOption().map((title) => {{name.pascalCase()}}(id: id, title: title)),
  );
}

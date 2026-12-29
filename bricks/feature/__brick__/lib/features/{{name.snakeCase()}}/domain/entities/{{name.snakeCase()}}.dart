import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_title.dart';

part '{{name.snakeCase()}}.freezed.dart';

/// A {{name.sentenceCase()}}. Holds only validated values, so it is always valid.
@freezed
abstract class {{name.pascalCase()}} with _${{name.pascalCase()}} {
  /// Creates a {{name.sentenceCase()}} from already-validated parts.
  const factory {{name.pascalCase()}}({required {{name.pascalCase()}}Id id, required {{name.pascalCase()}}Title title}) =
      _{{name.pascalCase()}};
}

import 'package:flutter_test/flutter_test.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_title.dart';

/// A valid [{{name.pascalCase()}}Title]; fails the test otherwise.
{{name.pascalCase()}}Title {{name.camelCase()}}TitleOf(String title) =>
    {{name.pascalCase()}}Title.create(title).getOrElse((f) => fail('$f'));

/// The primary [{{name.pascalCase()}}] with [title].
{{name.pascalCase()}} {{name.camelCase()}}Of(String title) =>
    {{name.pascalCase()}}(id: {{name.pascalCase()}}Id.primary, title: {{name.camelCase()}}TitleOf(title));

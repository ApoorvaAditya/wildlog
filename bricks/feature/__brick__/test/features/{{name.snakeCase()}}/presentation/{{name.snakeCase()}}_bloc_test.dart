import 'package:app_core/app_core.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/application/get_{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/application/save_{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/presentation/bloc/{{name.snakeCase()}}_bloc.dart';

import '../helpers.dart';

class _MockGet extends Mock implements Get{{name.pascalCase()}} {}

class _MockSave extends Mock implements Save{{name.pascalCase()}} {}

void main() {
  late _MockGet get{{name.pascalCase()}};
  late _MockSave save{{name.pascalCase()}};

  setUpAll(() => registerFallbackValue({{name.camelCase()}}Of('fallback')));

  setUp(() {
    get{{name.pascalCase()}} = _MockGet();
    save{{name.pascalCase()}} = _MockSave();
  });

  {{name.pascalCase()}}Bloc build() => {{name.pascalCase()}}Bloc(get{{name.pascalCase()}}, save{{name.pascalCase()}});

  blocTest<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
    'started with nothing saved emits [loading, empty]',
    setUp: () => when(
      () => get{{name.pascalCase()}}(const NoParams()),
    ).thenAnswer((_) async => right(const None())),
    build: build,
    act: (bloc) => bloc.add(const {{name.pascalCase()}}Event.started()),
    expect: () => const [{{name.pascalCase()}}State.loading(), {{name.pascalCase()}}State.empty()],
  );

  blocTest<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
    'started with a saved value emits [loading, loaded]',
    setUp: () => when(
      () => get{{name.pascalCase()}}(const NoParams()),
    ).thenAnswer((_) async => right(Some({{name.camelCase()}}Of('hi')))),
    build: build,
    act: (bloc) => bloc.add(const {{name.pascalCase()}}Event.started()),
    expect: () => [const {{name.pascalCase()}}State.loading(), {{name.pascalCase()}}State.loaded({{name.camelCase()}}Of('hi'))],
  );

  blocTest<{{name.pascalCase()}}Bloc, {{name.pascalCase()}}State>(
    'saved emits loaded, or error on failure',
    setUp: () => when(
      () => save{{name.pascalCase()}}(any()),
    ).thenAnswer((_) async => left(const {{name.pascalCase()}}Failure.storage())),
    build: build,
    act: (bloc) => bloc.add({{name.pascalCase()}}Event.saved({{name.camelCase()}}TitleOf('hi'))),
    expect: () => const [{{name.pascalCase()}}State.error({{name.pascalCase()}}Failure.storage())],
  );
}

import 'package:app_core/app_core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/datasources/{{name.snakeCase()}}_local_data_source.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/models/{{name.snakeCase()}}_model.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/data/repositories/{{name.snakeCase()}}_repository_impl.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';

import '../helpers.dart';

class _MockDataSource extends Mock implements {{name.pascalCase()}}LocalDataSource {}

class _MockLogger extends Mock implements AppLogger {}

void main() {
  late _MockDataSource dataSource;
  late {{name.pascalCase()}}RepositoryImpl repository;
  final id = {{name.pascalCase()}}Id.primary.value;

  setUpAll(() => registerFallbackValue(const {{name.pascalCase()}}Model(id: '', title: '')));

  setUp(() {
    dataSource = _MockDataSource();
    repository = {{name.pascalCase()}}RepositoryImpl(dataSource, _MockLogger());
  });

  test('returns None when nothing is stored', () async {
    when(
      () => dataSource.get{{name.pascalCase()}}(id),
    ).thenAnswer((_) async => right(const None()));
    expect(
      await repository.get{{name.pascalCase()}}(),
      right<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>(const None()),
    );
  });

  test('returns the stored value', () async {
    when(
      () => dataSource.get{{name.pascalCase()}}(id),
    ).thenAnswer(
      (_) async => right(Some({{name.pascalCase()}}Model(id: id, title: 'hi'))),
    );
    expect(
      await repository.get{{name.pascalCase()}}(),
      right<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>(Some({{name.camelCase()}}Of('hi'))),
    );
  });

  test('invalid stored data is corruptedData', () async {
    when(
      () => dataSource.get{{name.pascalCase()}}(id),
    ).thenAnswer(
      (_) async => right(Some({{name.pascalCase()}}Model(id: id, title: '  '))),
    );
    expect(
      await repository.get{{name.pascalCase()}}(),
      left<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>(const {{name.pascalCase()}}Failure.corruptedData()),
    );
  });

  test('storage failures are mapped, never thrown', () async {
    when(
      () => dataSource.get{{name.pascalCase()}}(any()),
    ).thenAnswer((_) async => left(const StorageFailure.unavailable()));
    when(
      () => dataSource.save{{name.pascalCase()}}(any()),
    ).thenAnswer((_) async => left(const StorageFailure.unavailable()));
    expect(
      await repository.get{{name.pascalCase()}}(),
      left<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>(const {{name.pascalCase()}}Failure.storage()),
    );
    expect(
      await repository.save{{name.pascalCase()}}({{name.camelCase()}}Of('hi')),
      left<{{name.pascalCase()}}Failure, Unit>(const {{name.pascalCase()}}Failure.storage()),
    );

    when(
      () => dataSource.get{{name.pascalCase()}}(any()),
    ).thenAnswer((_) async => left(const StorageFailure.corrupted()));
    expect(
      await repository.get{{name.pascalCase()}}(),
      left<{{name.pascalCase()}}Failure, Option<{{name.pascalCase()}}>>(const {{name.pascalCase()}}Failure.corruptedData()),
    );
  });

  test('a successful save passes through', () async {
    when(
      () => dataSource.save{{name.pascalCase()}}(any()),
    ).thenAnswer((_) async => right(unit));
    expect(
      await repository.save{{name.pascalCase()}}({{name.camelCase()}}Of('hi')),
      right<{{name.pascalCase()}}Failure, Unit>(unit),
    );
  });
}

import 'package:app_core/app_core.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/application/get_{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/application/save_{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/entities/{{name.snakeCase()}}.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_id.dart';
import 'package:{{package}}/features/{{name.snakeCase()}}/domain/value_objects/{{name.snakeCase()}}_title.dart';

part '{{name.snakeCase()}}_bloc.freezed.dart';
part '{{name.snakeCase()}}_event.dart';
part '{{name.snakeCase()}}_state.dart';

/// Turns {{name.sentenceCase()}} UI events into use-case calls.
@injectable
class {{name.pascalCase()}}Bloc extends Bloc<{{name.pascalCase()}}Event, {{name.pascalCase()}}State> {
  /// Creates the bloc. Dispatch [{{name.pascalCase()}}Event.started] to load.
  {{name.pascalCase()}}Bloc(this._get{{name.pascalCase()}}, this._save{{name.pascalCase()}})
    : super(const {{name.pascalCase()}}State.initial()) {
    on<{{name.pascalCase()}}Event>(_onEvent, transformer: sequential());
  }

  final Get{{name.pascalCase()}} _get{{name.pascalCase()}};
  final Save{{name.pascalCase()}} _save{{name.pascalCase()}};

  Future<void> _onEvent({{name.pascalCase()}}Event event, Emitter<{{name.pascalCase()}}State> emit) =>
      switch (event) {
        {{name.pascalCase()}}Started() => _onStarted(emit),
        {{name.pascalCase()}}Saved(:final title) => _onSaved(title, emit),
      };

  Future<void> _onStarted(Emitter<{{name.pascalCase()}}State> emit) async {
    emit(const {{name.pascalCase()}}State.loading());
    final result = await _get{{name.pascalCase()}}(const NoParams());
    emit(
      result.match(
        {{name.pascalCase()}}State.error,
        (stored) => stored.match({{name.pascalCase()}}State.empty, {{name.pascalCase()}}State.loaded),
      ),
    );
  }

  Future<void> _onSaved({{name.pascalCase()}}Title title, Emitter<{{name.pascalCase()}}State> emit) async {
    final result = await _save{{name.pascalCase()}}({{name.pascalCase()}}(id: {{name.pascalCase()}}Id.primary, title: title));
    emit(result.match({{name.pascalCase()}}State.error, {{name.pascalCase()}}State.loaded));
  }
}

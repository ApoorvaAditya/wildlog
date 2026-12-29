part of '{{name.snakeCase()}}_bloc.dart';

/// Every state the {{name.sentenceCase()}} screen can be in.
@freezed
sealed class {{name.pascalCase()}}State with _${{name.pascalCase()}}State {
  /// Nothing requested yet.
  const factory {{name.pascalCase()}}State.initial() = {{name.pascalCase()}}Initial;

  /// Loading.
  const factory {{name.pascalCase()}}State.loading() = {{name.pascalCase()}}Loading;

  /// Loaded, and nothing has been saved yet.
  const factory {{name.pascalCase()}}State.empty() = {{name.pascalCase()}}Empty;

  /// A saved [value] is available.
  const factory {{name.pascalCase()}}State.loaded({{name.pascalCase()}} value) = {{name.pascalCase()}}Loaded;

  /// The last operation failed; dispatch [{{name.pascalCase()}}Event.started] to recover.
  const factory {{name.pascalCase()}}State.error({{name.pascalCase()}}Failure failure) = {{name.pascalCase()}}Error;
}

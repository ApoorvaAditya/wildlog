part of '{{name.snakeCase()}}_bloc.dart';

/// Inputs to [{{name.pascalCase()}}Bloc].
@freezed
sealed class {{name.pascalCase()}}Event with _${{name.pascalCase()}}Event {
  /// Load (or reload after an error).
  const factory {{name.pascalCase()}}Event.started() = {{name.pascalCase()}}Started;

  /// The user saved a new, already-valid [title].
  const factory {{name.pascalCase()}}Event.saved({{name.pascalCase()}}Title title) = {{name.pascalCase()}}Saved;
}

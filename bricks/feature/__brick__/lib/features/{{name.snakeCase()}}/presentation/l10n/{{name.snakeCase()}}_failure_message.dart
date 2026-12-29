import 'package:{{package}}/features/{{name.snakeCase()}}/domain/failures/{{name.snakeCase()}}_failure.dart';
import 'package:{{package}}/l10n/l10n.dart';

/// Localized, user-facing text for [{{name.pascalCase()}}Failure].
extension {{name.pascalCase()}}FailureMessage on {{name.pascalCase()}}Failure {
  /// Localized description of this failure.
  String message(AppLocalizations l10n) => switch (this) {
    {{name.pascalCase()}}StorageFailure() => l10n.{{name.camelCase()}}ErrorStorage,
    {{name.pascalCase()}}CorruptedDataFailure() => l10n.{{name.camelCase()}}ErrorCorruptedData,
  };
}

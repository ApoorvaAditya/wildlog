import 'package:freezed_annotation/freezed_annotation.dart';

part '{{name.snakeCase()}}_failure.freezed.dart';

/// Every way a {{name.sentenceCase()}} operation can fail.
@freezed
sealed class {{name.pascalCase()}}Failure with _${{name.pascalCase()}}Failure {
  /// Local storage could not be read or written.
  const factory {{name.pascalCase()}}Failure.storage() = {{name.pascalCase()}}StorageFailure;

  /// Stored data exists but is not valid.
  const factory {{name.pascalCase()}}Failure.corruptedData() = {{name.pascalCase()}}CorruptedDataFailure;
}

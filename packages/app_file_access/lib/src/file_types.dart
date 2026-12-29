import 'dart:typed_data';

import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_types.freezed.dart';

/// A file extension without the dot: lowercase letters and digits, 1 to 10
/// characters (`pdf`, `png`).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FileExtension with _$FileExtension {
  const new _();

  const factory _internal(String value) = _FileExtension;

  static final RegExp _pattern = RegExp(r'^[a-z0-9]{1,10}$');

  /// Validates [input].
  static Either<ValueFailure<String>, FileExtension> create(String input) =>
      _pattern.hasMatch(input)
      ? right(FileExtension._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// A maximum file size in bytes: 1 byte to [maxBytes] (100 MB), because a
/// picked file is read fully into memory.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class FileSizeLimit with _$FileSizeLimit {
  const new _();

  const factory _internal(int bytes) = _FileSizeLimit;

  /// The largest limit that can be requested.
  static const int maxBytes = 100 * 1024 * 1024;

  /// Validates [bytes].
  static Either<ValueFailure<int>, FileSizeLimit> create(int bytes) =>
      switch (bytes) {
        < 1 => left(ValueFailure.belowMinimum(failedValue: bytes, min: 1)),
        > maxBytes => left(
          ValueFailure.aboveMaximum(failedValue: bytes, max: maxBytes),
        ),
        _ => right(FileSizeLimit._internal(bytes)),
      };
}

/// A file the user picked, fully read.
///
/// The name is non-blank, and the size is `bytes.length`: there is no
/// separate size to disagree with it.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PickedFile with _$PickedFile {
  const new _();

  const factory _internal({required String name, required Uint8List bytes}) =
      _PickedFile;

  /// Validates [name] (trimmed, non-blank, including the extension).
  static Either<ValueFailure<String>, PickedFile> create({
    required String name,
    required Uint8List bytes,
  }) {
    final trimmed = name.trim();
    return trimmed.isEmpty
        ? left(ValueFailure.invalidFormat(failedValue: name))
        : right(PickedFile._internal(name: trimmed, bytes: bytes));
  }
}

/// Why picking a file failed. Cancelling is not a failure (it is `None`).
@freezed
sealed class FilePickFailure with _$FilePickFailure {
  /// The file is larger than the requested limit.
  const factory tooLarge(FileSizeLimit limit) = FileTooLarge;

  /// The platform could not provide the file (permissions, picker error,
  /// unreadable file).
  const factory unavailable() = FileUnavailable;
}

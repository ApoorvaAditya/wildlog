import 'package:app_file_access/src/file_picker_service.dart';
import 'package:app_file_access/src/file_types.dart';
import 'package:file_picker/file_picker.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// [FilePickerService] backed by the `file_picker` package.
@LazySingleton(as: FilePickerService)
final class FilePickerPackageService implements FilePickerService {
  /// Creates the service.
  const new();

  @override
  Future<Either<FilePickFailure, Option<PickedFile>>> pickFile({
    required FileSizeLimit maxSize,
    Set<FileExtension> allowedExtensions = const {},
  }) async {
    try {
      final picked = await FilePicker.pickFiles(
        type: allowedExtensions.isEmpty ? FileType.any : FileType.custom,
        allowedExtensions: allowedExtensions.isEmpty
            ? null
            : [for (final e in allowedExtensions) e.value],
      );
      if (picked.isEmpty) return right(const None());

      final file = picked.first;
      final size = file.lengthSync() ?? await file.length();
      if (size != null && size > maxSize.bytes) {
        return left(FilePickFailure.tooLarge(maxSize));
      }
      final bytes = await file.readAsBytes();
      // The size was unknown up front: check what was actually read.
      if (bytes.length > maxSize.bytes) {
        return left(FilePickFailure.tooLarge(maxSize));
      }
      // A file the platform cannot name is as unusable as an unreadable one.
      final named = PickedFile.create(name: file.name, bytes: bytes);
      return switch (named) {
        Left() => left(const FilePickFailure.unavailable()),
        Right(:final value) => right(Some(value)),
      };
    } on Object {
      return left(const FilePickFailure.unavailable());
    }
  }
}

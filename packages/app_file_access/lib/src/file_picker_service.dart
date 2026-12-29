import 'package:app_file_access/src/file_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:meta/meta.dart';

/// Lets the user pick one file. Never throws.
abstract interface class FilePickerService {
  /// Opens the system file picker. `Right(None)` means the user cancelled.
  ///
  /// [allowedExtensions] empty means any file. A file larger than
  /// [maxSize] is refused with `FilePickFailure.tooLarge` before it is read.
  @useResult
  Future<Either<FilePickFailure, Option<PickedFile>>> pickFile({
    required FileSizeLimit maxSize,
    Set<FileExtension> allowedExtensions = const {},
  });
}

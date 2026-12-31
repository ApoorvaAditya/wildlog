import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'google_photos_album_url.freezed.dart';

/// Always-valid link to a shared Google Photos album: `https` on
/// `photos.app.goo.gl` (share links) or `photos.google.com`.
@Freezed(copyWith: false)
abstract class GooglePhotosAlbumUrl with _$GooglePhotosAlbumUrl {
  const new _();

  const factory _internal(Uri uri) = _GooglePhotosAlbumUrl;

  /// Validates [input]: an `https` link on one of the hosts above.
  static Either<ValueFailure<String>, GooglePhotosAlbumUrl> create(
    String input,
  ) {
    final uri = Uri.tryParse(input.trim());
    return uri != null &&
            uri.isScheme('https') &&
            const {'photos.app.goo.gl', 'photos.google.com'}.contains(uri.host)
        ? right(GooglePhotosAlbumUrl._internal(uri))
        : left(ValueFailure.invalidFormat(failedValue: input));
  }

  @override
  String toString() => uri.toString();
}

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wildlog/features/visits/domain/value_objects/device_photo_id.dart';
import 'package:wildlog/features/visits/domain/value_objects/google_photos_album_url.dart';

part 'photo_ref.freezed.dart';

/// Where a visit's photos are. The app stores references only, never the
/// photos themselves.
@freezed
sealed class PhotoRef with _$PhotoRef {
  /// A photo in the phone's library. Shows only on that phone.
  const factory device(DevicePhotoId id) = DevicePhotoRef;

  /// A shared Google Photos album the user pasted. Opens anywhere.
  const factory googlePhotosAlbum(GooglePhotosAlbumUrl url) =
      GooglePhotosAlbumRef;
}

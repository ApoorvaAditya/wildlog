import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'device_photo_id.freezed.dart';

/// Always-valid id of a photo in the phone's own library (the camera roll).
/// The app keeps only this reference, never a copy of the photo, so the
/// photo shows only on the phone that holds it.
///
/// 1 to [maxLength] characters, no whitespace.
@Freezed(copyWith: false)
abstract class DevicePhotoId with _$DevicePhotoId {
  const new _();

  const factory _internal(String value) = _DevicePhotoId;

  /// Longest id accepted.
  static const int maxLength = 256;

  static final RegExp _pattern = RegExp(r'^\S{1,256}$');

  /// Validates [input].
  static Either<ValueFailure<String>, DevicePhotoId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(DevicePhotoId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

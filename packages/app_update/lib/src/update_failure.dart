import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_failure.freezed.dart';

/// Why the store page could not be opened.
@freezed
sealed class UpdateFailure with _$UpdateFailure {
  /// There is no store page for this app on this platform, or it could not
  /// be opened.
  const factory unavailable() = UpdateUnavailable;
}

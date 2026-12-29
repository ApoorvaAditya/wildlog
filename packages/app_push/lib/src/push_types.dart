import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'push_types.freezed.dart';

/// A device push token: 1 to 4096 characters, no whitespace. It identifies a
/// device to the push service, so it is sensitive: [toString] hides it.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class PushToken with _$PushToken {
  const new _();

  const factory _internal(String value) = _PushToken;

  static final RegExp _pattern = RegExp(r'^\S{1,4096}$');

  /// Validates [input]. The failed value is redacted.
  static Either<ValueFailure<String>, PushToken> create(String input) =>
      _pattern.hasMatch(input)
      ? right(PushToken._internal(input))
      : left(const ValueFailure.invalidFormat(failedValue: '<redacted>'));

  @override
  String toString() => 'PushToken(<redacted>)';
}

/// Which kind of device a token belongs to, so the backend sends through the
/// right channel.
enum PushPlatform {
  /// Android.
  android,

  /// iPhone and iPad.
  ios,

  /// macOS.
  macos,

  /// Web.
  web,

  /// Windows.
  windows,

  /// Linux.
  linux,
}

/// The device a registration is for. A class (not the bare [PushPlatform]
/// enum) so dependency injection can provide it.
@freezed
abstract class PushDevice with _$PushDevice {
  /// A device of [platform].
  const factory(PushPlatform platform) = _PushDevice;
}

/// Whether the user allowed notifications.
enum PushPermission {
  /// Notifications are allowed.
  granted,

  /// iOS only: delivered quietly, without an alert, until the user decides.
  provisional,

  /// The user refused. The app cannot ask again; only system settings help.
  denied,

  /// The user has not been asked yet.
  notDetermined,
}

/// A notification that arrived or was opened. All parts are optional: a
/// "data-only" push has no title or body.
@freezed
abstract class PushMessage with _$PushMessage {
  /// Creates a message.
  const factory({
    required Option<String> id,
    required Option<String> title,
    required Option<String> body,
    required Map<String, String> data,
  }) = _PushMessage;
}

/// Why a push operation failed.
@freezed
sealed class PushFailure with _$PushFailure {
  /// The user has not allowed notifications.
  const factory permissionDenied() = PushPermissionDenied;

  /// Push is not available (no service on this device or platform, no
  /// network, no token yet).
  const factory unavailable() = PushUnavailable;

  /// Anything else.
  const factory failed() = PushFailed;
}

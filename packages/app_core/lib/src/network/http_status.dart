import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'http_status.freezed.dart';

/// An HTTP status code in the client-error range (400–499).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ClientErrorStatus with _$ClientErrorStatus {
  const new _();

  const factory _internal(int code) = _ClientErrorStatus;

  /// `Some` when [code] is a 4xx status.
  static Option<ClientErrorStatus> fromCode(int code) =>
      code >= 400 && code < 500
      ? Some(ClientErrorStatus._internal(code))
      : const None();
}

/// An HTTP status code in the server-error range (500–599).
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ServerErrorStatus with _$ServerErrorStatus {
  const new _();

  const factory _internal(int code) = _ServerErrorStatus;

  /// `Some` when [code] is a 5xx status.
  static Option<ServerErrorStatus> fromCode(int code) =>
      code >= 500 && code < 600
      ? Some(ServerErrorStatus._internal(code))
      : const None();
}

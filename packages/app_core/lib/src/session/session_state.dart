import 'package:app_core/src/errors/value_failure.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_state.freezed.dart';

/// Identifies the signed-in user inside the app: 1 to 128 characters, no
/// whitespace. An auth backend's own id type maps to it.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class SessionUserId with _$SessionUserId {
  const new _();

  const factory _internal(String value) = _SessionUserId;

  static final RegExp _pattern = RegExp(r'^\S{1,128}$');

  /// Validates [input].
  static Either<ValueFailure<String>, SessionUserId> create(String input) =>
      _pattern.hasMatch(input)
      ? right(SessionUserId._internal(input))
      : left(ValueFailure.invalidFormat(failedValue: input));
}

/// Whether someone is signed in.
@freezed
sealed class SessionState with _$SessionState {
  /// Nobody is signed in (or the app has no accounts).
  const factory signedOut() = SessionSignedOut;

  /// [user] is signed in.
  const factory signedIn(SessionUserId user) = SessionSignedIn;
}

/// The signed-in state, for routing and per-user cleanup. An auth feature
/// implements it (see `app_auth`); the template registers one that is always
/// signed out, which together with an open `AuthRoutePolicy` gates nothing.
abstract interface class SessionStatus {
  /// Who is signed in now.
  SessionState get state;

  /// Every change of [state].
  Stream<SessionState> get changes;
}

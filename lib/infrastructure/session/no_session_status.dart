import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';

/// Default [SessionStatus]: the template has no accounts, so nobody is ever
/// signed in. With the default open `AuthRoutePolicy` nothing is gated.
///
/// An auth feature replaces this registration (see `app_auth`'s
/// `AuthSessionStatus`) and registers a gated `AuthRoutePolicy`.
@LazySingleton(as: SessionStatus)
final class NoSessionStatus implements SessionStatus {
  /// Creates the status.
  const new();

  @override
  SessionState get state => const SessionState.signedOut();

  @override
  Stream<SessionState> get changes => const Stream<SessionState>.empty();
}

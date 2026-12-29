import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:injectable/injectable.dart';
import 'package:template/infrastructure/storage/data_erasure_module.dart';

/// Erases the data of the user who signed out (or was replaced by another
/// user), so the next person on this device never sees it.
///
/// It uses the `userDataEraser`: only `StorageScope.user` stores are cleared;
/// the theme, language, consent and app lock stay. A failure is logged and
/// leaves the data for the next sign-out to try again.
///
/// Created when the dependency container starts (an eager singleton) and
/// alive for the whole app; nothing depends on it, hence no interface.
@singleton
final class SessionDataCleaner {
  /// Watches the session and erases with the eraser when a signed-in user
  /// leaves.
  new(SessionStatus session, @Named(userDataEraser) this._eraser, this._logger)
    : _previous = session.state {
    _subscription = session.changes.listen(_onChange);
  }

  final LocalDataEraser _eraser;
  final AppLogger _logger;
  late final StreamSubscription<SessionState> _subscription;
  SessionState _previous;

  void _onChange(SessionState next) {
    final previous = _previous;
    _previous = next;
    if (previous is SessionSignedIn && next != previous) {
      unawaited(_erase());
    }
  }

  Future<void> _erase() async {
    final result = await _eraser.erase();
    if (result.isLeft()) {
      _logger.error("Could not erase the previous user's data");
    }
  }

  /// Stops watching.
  @disposeMethod
  Future<void> dispose() => _subscription.cancel();
}

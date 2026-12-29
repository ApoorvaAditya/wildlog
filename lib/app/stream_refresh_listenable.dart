import 'dart:async';

import 'package:flutter/foundation.dart';

/// A `Listenable` that notifies whenever `stream` emits, for go_router's
/// `refreshListenable`: the router re-runs its redirect when the sign-in state
/// changes.
///
/// Create it in a hook (`useMemoized`) and dispose it with the router.
final class StreamRefreshListenable extends ChangeNotifier {
  /// Starts listening to [stream].
  new(Stream<Object?> stream) {
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<Object?> _subscription;

  @override
  void dispose() {
    unawaited(_subscription.cancel());
    super.dispose();
  }
}

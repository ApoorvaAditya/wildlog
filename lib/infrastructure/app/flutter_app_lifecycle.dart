import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:injectable/injectable.dart';

/// [AppLifecycle] backed by Flutter's [AppLifecycleListener].
@LazySingleton(as: AppLifecycle)
final class FlutterAppLifecycle implements AppLifecycle {
  /// Listens to [binding] (pass the test binding in widget tests).
  new(WidgetsBinding binding)
    : _binding = binding,
      _controller = StreamController<AppLifecycleStatus>.broadcast() {
    _listener = AppLifecycleListener(
      binding: binding,
      onStateChange: (state) => _controller.add(_toStatus(state)),
    );
  }

  /// Production instance used by DI.
  @factoryMethod
  new create() : this(WidgetsBinding.instance);

  final WidgetsBinding _binding;
  final StreamController<AppLifecycleStatus> _controller;
  late final AppLifecycleListener _listener;

  @override
  AppLifecycleStatus get current =>
      _toStatus(_binding.lifecycleState ?? AppLifecycleState.resumed);

  @override
  Stream<AppLifecycleStatus> get changes => _controller.stream;

  /// Stops listening. The DI singleton lives as long as the app; this is for
  /// tests and short-lived instances.
  Future<void> dispose() async {
    _listener.dispose();
    await _controller.close();
  }

  static AppLifecycleStatus _toStatus(AppLifecycleState state) =>
      switch (state) {
        AppLifecycleState.resumed => AppLifecycleStatus.resumed,
        AppLifecycleState.inactive => AppLifecycleStatus.inactive,
        AppLifecycleState.hidden => AppLifecycleStatus.hidden,
        AppLifecycleState.paused => AppLifecycleStatus.paused,
        AppLifecycleState.detached => AppLifecycleStatus.detached,
      };
}

import 'dart:async';

import 'package:app_shortcuts/src/shortcut_failure.dart';
import 'package:app_shortcuts/src/shortcut_service.dart';
import 'package:app_shortcuts/src/shortcut_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:quick_actions/quick_actions.dart';

/// [ShortcutService] backed by `quick_actions` (iOS, Android).
///
/// Typestate: obtained only through [start], which registers the activation
/// handler first, so a cold-start shortcut is never missed.
@Singleton(as: ShortcutService)
final class QuickActionsShortcutService implements ShortcutService {
  new _(this._quickActions, this._controller);

  /// Initialises the plugin and returns the service. Where the platform has
  /// no shortcuts (desktop, web) the service is inert instead of failing.
  @factoryMethod
  @preResolve
  static Future<QuickActionsShortcutService> start() =>
      startWith(const QuickActions());

  /// [start] with a given [quickActions] plugin instance (for tests).
  @visibleForTesting
  static Future<QuickActionsShortcutService> startWith(
    QuickActions quickActions,
  ) async {
    // ignore: close_sinks, activations live as long as the app (the service is an app-lifetime singleton).
    final controller = StreamController<ShortcutId>();
    try {
      await quickActions.initialize(
        (type) => ShortcutId.create(type).match(
          (_) {}, // not one of ours: ignore
          controller.add,
        ),
      );
    } on Object {
      // No shortcut support here; setShortcuts will be a no-op too.
      return QuickActionsShortcutService._(none(), controller);
    }
    return QuickActionsShortcutService._(Some(quickActions), controller);
  }

  final Option<QuickActions> _quickActions;
  final StreamController<ShortcutId> _controller;

  @override
  Stream<ShortcutId> get activations => _controller.stream;

  @override
  Future<Either<ShortcutFailure, Unit>> setShortcuts(
    ShortcutSet shortcuts,
  ) => _quickActions.match(
    // A platform without shortcuts has nothing to publish to: not a failure.
    () async => right(unit),
    (plugin) => TaskEither<ShortcutFailure, Unit>.tryCatch(() async {
      await plugin.setShortcutItems([
        for (final s in shortcuts.shortcuts)
          ShortcutItem(type: s.id.value, localizedTitle: s.title),
      ]);
      return unit;
    }, (_, _) => const ShortcutFailure.unavailable()).run(),
  );
}

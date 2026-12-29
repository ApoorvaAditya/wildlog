import 'dart:async';

import 'package:app_core/app_core.dart';
import 'package:app_push/app_push.dart';
import 'package:app_push_fcm/src/fcm_client.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';

/// [PushService] over FCM (with APNs underneath on Apple platforms).
///
/// Typestate: obtained only through [start], which initialises Firebase and
/// reads the message that launched the app, so [launchMessage] is already
/// known. Every call is guarded: a transport that fails reports a
/// `PushFailure`, it never throws.
///
/// **Background and terminated messages** need a top-level handler registered
/// before `runApp` (`FirebaseMessaging.onBackgroundMessage`); see the README.
@Singleton(as: PushService)
final class FcmPushService implements PushService {
  new _(this._client, this._logger, this.launchMessage);

  // coverage:ignore-start
  // Needs a Firebase project and a device: exercised by running the app.

  /// Initialises Firebase with [options] and starts the service.
  @factoryMethod
  @preResolve
  static Future<FcmPushService> start(
    FirebaseOptions options,
    AppLogger logger,
  ) async {
    final client = await FirebaseFcmClient.start(options);
    final service = await startWith(client, logger);
    return service;
  }
  // coverage:ignore-end

  /// [start] over a prepared client (tests).
  @visibleForTesting
  static Future<FcmPushService> startWith(
    FcmClient client,
    AppLogger logger,
  ) async {
    Option<PushMessage> launch = const None();
    try {
      launch = Option.fromNullable(await client.initialMessage);
    } on Object catch (error, stackTrace) {
      logger.error(
        'Could not read the launch message',
        error: error,
        stackTrace: stackTrace,
      );
    }
    return FcmPushService._(client, logger, launch);
  }

  final FcmClient _client;
  final AppLogger _logger;

  @override
  final Option<PushMessage> launchMessage;

  Future<Either<PushFailure, T>> _guard<T>(
    String what,
    Future<T> Function() run,
  ) async {
    try {
      return right(await run());
    } on Object catch (error, stackTrace) {
      _logger.error('Could not $what', error: error, stackTrace: stackTrace);
      return left(const PushFailure.failed());
    }
  }

  @override
  Future<PushPermission> permission() async {
    try {
      return await _client.permission();
    } on Object {
      return PushPermission.notDetermined;
    }
  }

  @override
  Future<Either<PushFailure, PushPermission>> requestPermission() async =>
      (await _guard(
        'ask for notification permission',
        _client.requestPermission,
      )).flatMap(
        (permission) => permission == PushPermission.denied
            ? left(const PushFailure.permissionDenied())
            : right(permission),
      );

  @override
  Future<Option<PushToken>> token() async {
    try {
      return Option.fromNullable(await _client.token())
          .flatMap((raw) => PushToken.create(raw).toOption());
    } on Object {
      // No token yet (no permission, no network, APNs not ready): none.
      return const None();
    }
  }

  @override
  Stream<PushToken> get tokenChanges => _client.tokenRefreshes
      .map((raw) => PushToken.create(raw).toOption())
      .expand((token) => [if (token case Some(:final value)) value]);

  @override
  Stream<PushMessage> get foregroundMessages => _client.foreground;

  @override
  Stream<PushMessage> get openedMessages => _client.opened;

  @override
  Future<Either<PushFailure, Unit>> deleteToken() async => (await _guard(
    'delete the push token',
    _client.deleteToken,
  )).map((_) => unit);
}

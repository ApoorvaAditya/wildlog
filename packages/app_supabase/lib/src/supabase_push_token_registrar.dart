import 'package:app_push/app_push.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;

/// [PushTokenRegistrar] that stores device tokens in Supabase through the
/// `register_device_token` and `unregister_device_token` functions of the
/// package's migration (`supabase/migrations/`), which enforce that a user
/// can only touch their own tokens.
///
/// The Supabase session supplies the user: registering while signed out
/// fails (the database rejects it) and is reported as `unavailable`.
@LazySingleton(as: PushTokenRegistrar)
final class SupabasePushTokenRegistrar implements PushTokenRegistrar {
  /// Calls the database functions through [_rest].
  const new(this._rest);

  final sb.PostgrestClient _rest;

  @override
  Future<Either<PushFailure, Unit>> register(
    PushToken token,
    PushPlatform platform,
  ) => _call('register_device_token', {
    'p_token': token.value,
    'p_platform': platform.name,
  });

  @override
  Future<Either<PushFailure, Unit>> unregister(PushToken token) =>
      _call('unregister_device_token', {'p_token': token.value});

  Future<Either<PushFailure, Unit>> _call(
    String function,
    Map<String, dynamic> params,
  ) async {
    try {
      await _rest.rpc<void>(function, params: params);
      return right(unit);
    } on sb.PostgrestException {
      return left(const PushFailure.failed());
    } on Object {
      // No network, a timeout, a bad response: try again later.
      return left(const PushFailure.unavailable());
    }
  }
}

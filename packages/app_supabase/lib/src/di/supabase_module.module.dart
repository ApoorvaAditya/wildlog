// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_auth/app_auth.dart' as _i267;
import 'package:app_core/app_core.dart' as _i130;
import 'package:app_push/app_push.dart' as _i568;
import 'package:app_supabase/src/di/supabase_module.dart' as _i769;
import 'package:app_supabase/src/supabase_auth_service.dart' as _i182;
import 'package:app_supabase/src/supabase_config.dart' as _i16;
import 'package:app_supabase/src/supabase_push_token_registrar.dart' as _i750;
import 'package:injectable/injectable.dart' as _i526;
import 'package:supabase_flutter/supabase_flutter.dart' as _i454;

class AppSupabasePackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final supabaseClientModule = _$SupabaseClientModule();
    await gh.singletonAsync<_i267.AuthService>(
      () => _i182.SupabaseAuthService.start(
        gh<_i16.SupabaseConfig>(),
        gh<_i130.SecureStorage>(),
        gh<_i130.AppLogger>(),
      ),
      preResolve: true,
    );
    gh.lazySingleton<_i454.PostgrestClient>(
      () => supabaseClientModule.postgrest(gh<_i267.AuthService>()),
    );
    gh.lazySingleton<_i568.PushTokenRegistrar>(
      () => _i750.SupabasePushTokenRegistrar(gh<_i454.PostgrestClient>()),
    );
  }
}

class _$SupabaseClientModule extends _i769.SupabaseClientModule {}

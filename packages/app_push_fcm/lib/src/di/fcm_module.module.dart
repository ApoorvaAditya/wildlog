// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_push/app_push.dart' as _i568;
import 'package:app_push_fcm/src/di/fcm_module.dart' as _i807;
import 'package:app_push_fcm/src/fcm_push_service.dart' as _i147;
import 'package:firebase_core/firebase_core.dart' as _i982;
import 'package:injectable/injectable.dart' as _i526;

class AppPushFcmPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final fcmPlatformModule = _$FcmPlatformModule();
    gh.lazySingleton<_i568.PushDevice>(() => fcmPlatformModule.pushDevice());
    await gh.singletonAsync<_i568.PushService>(
      () => _i147.FcmPushService.start(
        gh<_i982.FirebaseOptions>(),
        gh<_i130.AppLogger>(),
      ),
      preResolve: true,
    );
  }
}

class _$FcmPlatformModule extends _i807.FcmPlatformModule {}

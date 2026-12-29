// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_biometrics/src/app_lock.dart' as _i619;
import 'package:app_biometrics/src/biometric_authenticator.dart' as _i427;
import 'package:app_biometrics/src/di/biometrics_module.dart' as _i419;
import 'package:app_biometrics/src/lock_policy.dart' as _i814;
import 'package:app_core/app_core.dart' as _i130;
import 'package:injectable/injectable.dart' as _i526;

class AppBiometricsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final biometricsStorageModule = _$BiometricsStorageModule();
    gh.lazySingleton<_i427.BiometricAuthenticator>(
      () => _i427.LocalAuthAuthenticator(),
    );
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => biometricsStorageModule.openAppLock(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'biometrics_app_lock',
      preResolve: true,
    );
    await gh.singletonAsync<_i619.AppLock>(
      () => _i619.BiometricAppLock.start(
        gh<_i130.KeyValueStorage>(instanceName: 'biometrics_app_lock'),
        gh<_i427.BiometricAuthenticator>(),
        gh<_i130.AppLifecycle>(),
        gh<_i130.AppLogger>(),
        gh<_i814.LockPolicy>(),
        gh<_i130.Clock>(),
      ),
      preResolve: true,
    );
  }
}

class _$BiometricsStorageModule extends _i419.BiometricsStorageModule {}

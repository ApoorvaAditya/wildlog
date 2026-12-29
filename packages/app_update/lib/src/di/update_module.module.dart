// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_update/src/di/update_module.dart' as _i277;
import 'package:app_update/src/update_checker.dart' as _i1013;
import 'package:app_update/src/update_policy.dart' as _i402;
import 'package:injectable/injectable.dart' as _i526;

class AppUpdatePackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final updateModule = _$UpdateModule();
    await gh.singletonAsync<_i1013.UpgraderUpdateChecker>(
      () => _i1013.UpgraderUpdateChecker.start(gh<_i402.UpdatePolicy>()),
      preResolve: true,
    );
    gh.lazySingleton<_i1013.UpdateChecker>(
      () => updateModule.updateChecker(gh<_i1013.UpgraderUpdateChecker>()),
    );
  }
}

class _$UpdateModule extends _i277.UpdateModule {}

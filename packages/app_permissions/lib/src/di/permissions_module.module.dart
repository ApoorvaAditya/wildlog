// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_permissions/src/permission_handler_service.dart' as _i5;
import 'package:app_permissions/src/permission_service.dart' as _i884;
import 'package:injectable/injectable.dart' as _i526;

class AppPermissionsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i884.PermissionService>(
      () => const _i5.PermissionHandlerService(),
    );
  }
}

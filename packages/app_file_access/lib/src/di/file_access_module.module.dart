// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_file_access/src/file_picker_package_service.dart' as _i998;
import 'package:app_file_access/src/file_picker_service.dart' as _i52;
import 'package:injectable/injectable.dart' as _i526;

class AppFileAccessPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) {
    gh.lazySingleton<_i52.FilePickerService>(
      () => const _i998.FilePickerPackageService(),
    );
  }
}

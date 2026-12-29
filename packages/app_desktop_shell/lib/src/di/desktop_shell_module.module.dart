// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_desktop_shell/src/desktop_shell.dart' as _i112;
import 'package:app_desktop_shell/src/native_desktop_shell.dart' as _i279;
import 'package:injectable/injectable.dart' as _i526;

class AppDesktopShellPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    await gh.singletonAsync<_i112.DesktopShell>(
      () => _i279.NativeDesktopShell.start(gh<_i279.DesktopShellSettings>()),
      preResolve: true,
    );
  }
}

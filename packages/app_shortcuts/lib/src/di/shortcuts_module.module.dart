// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_shortcuts/src/quick_actions_shortcut_service.dart' as _i492;
import 'package:app_shortcuts/src/shortcut_service.dart' as _i29;
import 'package:injectable/injectable.dart' as _i526;

class AppShortcutsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    await gh.singletonAsync<_i29.ShortcutService>(
      () => _i492.QuickActionsShortcutService.start(),
      preResolve: true,
    );
  }
}

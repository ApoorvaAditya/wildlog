// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_deep_links/src/deep_link_policy.dart' as _i1060;
import 'package:app_deep_links/src/deep_link_service.dart' as _i691;
import 'package:injectable/injectable.dart' as _i526;

class AppDeepLinksPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    await gh.singletonAsync<_i691.DeepLinkService>(
      () => _i691.AppLinksDeepLinkService.start(
        gh<_i1060.DeepLinkPolicy>(),
        gh<_i130.AppLogger>(),
      ),
      preResolve: true,
    );
  }
}

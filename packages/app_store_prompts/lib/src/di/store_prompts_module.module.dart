// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'dart:async' as _i687;

import 'package:app_core/app_core.dart' as _i130;
import 'package:app_store_prompts/src/di/store_prompts_module.dart' as _i1014;
import 'package:app_store_prompts/src/in_app_review_prompter.dart' as _i431;
import 'package:app_store_prompts/src/review_prompter.dart' as _i210;
import 'package:injectable/injectable.dart' as _i526;

class AppStorePromptsPackageModule extends _i526.MicroPackageModule {
  // initializes the registration of main-scope dependencies inside of GetIt
  @override
  _i687.FutureOr<void> init(_i526.GetItHelper gh) async {
    final storePromptsStorageModule = _$StorePromptsStorageModule();
    await gh.singletonAsync<_i130.KeyValueStorage>(
      () => storePromptsStorageModule.openReviewHistory(
        gh<_i130.KeyValueStorageFactory>(),
      ),
      instanceName: 'store_prompts_review_history',
      preResolve: true,
    );
    gh.lazySingleton<_i210.ReviewPrompter>(
      () => _i431.InAppReviewPrompter.create(
        gh<_i130.KeyValueStorage>(instanceName: 'store_prompts_review_history'),
        gh<_i130.AppLogger>(),
        gh<_i130.Clock>(),
      ),
    );
  }
}

class _$StorePromptsStorageModule extends _i1014.StorePromptsStorageModule {}

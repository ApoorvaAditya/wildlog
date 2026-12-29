import 'package:app_core/app_core.dart';
import 'package:app_store_prompts/src/in_app_review_prompter.dart';
import 'package:app_store_prompts/src/store_prompts_namespace.dart';
import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppStorePromptsPackageModule`. It needs the app's `KeyValueStorageFactory`
/// and `AppLogger`, so list it in `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initStorePromptsPackage() {}

/// Registers the package's own storage (opened before the app starts).
@module
abstract class StorePromptsStorageModule {
  /// The review history store.
  @preResolve
  @singleton
  @Named(reviewHistoryStorage)
  Future<KeyValueStorage> openReviewHistory(KeyValueStorageFactory factory) =>
      factory.open(StorePromptsNamespace.reviewHistory);
}

import 'package:app_core/app_core.dart';

/// The package's own stores. Prefixed so they never collide with the app's.
enum StorePromptsNamespace implements StorageNamespace {
  /// Launch counts and review-request dates.
  reviewHistory;

  @override
  String get storageName => switch (this) {
    reviewHistory => 'store_prompts_review_history',
  };

  @override
  StorageScope get scope => switch (this) {
    reviewHistory => StorageScope.device,
  };

  @override
  List<StorageMigration> get migrations => switch (this) {
    reviewHistory => const [],
  };
}

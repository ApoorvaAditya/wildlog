/// Privacy and store-compliance building blocks: versioned consent that
/// defaults to "no", and an account-deletion flow that cannot skip
/// confirmation.
library;

export 'src/account_deletion.dart';
export 'src/consent.dart';
export 'src/consent_service.dart';
export 'src/di/privacy_module.dart';
export 'src/di/privacy_module.module.dart';
export 'src/privacy_namespace.dart';

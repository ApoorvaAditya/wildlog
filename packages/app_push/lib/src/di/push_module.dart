import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppPushPackageModule`. It registers `PushRegistration`, which needs a
/// `PushService` and a `PushTokenRegistrar` (from adapter packages), a
/// `PushDevice` and the app's `AppLogger`, so list it in
/// `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initPushPackage() {}

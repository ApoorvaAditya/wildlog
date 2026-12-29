import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppNotificationsPackageModule`. It needs an app-registered
/// `NotificationSettings`, so list it in `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initNotificationsPackage() {}

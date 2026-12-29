import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppDeepLinksPackageModule`. It needs the app's `AppLogger` and an
/// app-registered `DeepLinkPolicy`, so list it in
/// `externalPackageModulesAfter`.
@InjectableInit.microPackage()
void initDeepLinksPackage() {}

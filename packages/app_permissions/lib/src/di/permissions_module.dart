import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppPermissionsPackageModule` (see the README for opting in).
@InjectableInit.microPackage()
void initPermissionsPackage() {}

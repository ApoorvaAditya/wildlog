import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppFileAccessPackageModule` (see the README for opting in).
@InjectableInit.microPackage()
void initFileAccessPackage() {}

import 'package:injectable/injectable.dart';

/// Marks this package as an injectable micro-package: code generation emits
/// `AppShortcutsPackageModule` (see the README for opting in).
@InjectableInit.microPackage()
void initShortcutsPackage() {}

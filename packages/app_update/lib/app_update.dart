/// App update prompts over `upgrader`: a validated version and policy, a
/// closed `UpdateStatus`, and a gate that shows the store prompt.
///
/// Optional: the app opts in by depending on this package and listing
/// `AppUpdatePackageModule` (see the README).
library;

// `AppVersion` now lives in app_core (the desktop update package uses it too);
// it is re-exported so existing imports keep working.
export 'package:app_core/app_core.dart' show AppVersion;

export 'src/di/update_module.dart';
export 'src/di/update_module.module.dart';
export 'src/update_checker.dart';
export 'src/update_failure.dart';
export 'src/update_gate.dart';
export 'src/update_policy.dart';
export 'src/update_status.dart';
export 'src/update_texts.dart';

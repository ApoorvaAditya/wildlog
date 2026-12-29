import 'dart:async';

import 'package:leak_tracker_flutter_testing/leak_tracker_flutter_testing.dart';

/// Runs before every test file: widget tests fail if they leave behind an
/// undisposed controller, focus node or similar object.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  LeakTesting.enable();
  // `liquid_glass_widgets` keeps one 1x1 placeholder `Image` in a static field
  // for as long as the app runs.
  LeakTesting.settings = LeakTesting.settings.withIgnored(
    notDisposed: const {'Image': null},
  );
  await testMain();
}

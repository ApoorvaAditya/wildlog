import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template/infrastructure/app/flutter_app_lifecycle.dart';

void main() {
  testWidgets('maps and emits lifecycle transitions', (tester) async {
    final lifecycle = FlutterAppLifecycle(tester.binding);
    addTearDown(lifecycle.dispose);

    final seen = <AppLifecycleStatus>[];
    final subscription = lifecycle.changes.listen(seen.add);
    addTearDown(subscription.cancel);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();

    expect(seen, [
      AppLifecycleStatus.inactive,
      AppLifecycleStatus.hidden,
      AppLifecycleStatus.paused,
    ]);
    expect(lifecycle.current, AppLifecycleStatus.paused);

    tester.binding
      ..handleAppLifecycleStateChanged(AppLifecycleState.hidden)
      ..handleAppLifecycleStateChanged(AppLifecycleState.inactive)
      ..handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  });
}

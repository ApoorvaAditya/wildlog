import 'package:app_core/app_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:template/infrastructure/app/flutter_app_lifecycle.dart';
import 'package:template/infrastructure/logging/crash_reporting_app_logger.dart';
import 'package:template/infrastructure/network/connectivity_plus_service.dart';
import 'package:template/infrastructure/storage/flutter_secure_storage_impl.dart';

void main() {
  test('production factories build without touching the platform', () {
    expect(FlutterSecureStorageImpl.create(), isA<SecureStorage>());
    expect(ConnectivityPlusService.create(), isA<ConnectivityService>());
  });

  testWidgets('FlutterAppLifecycle.create listens to the real binding', (
    tester,
  ) async {
    final lifecycle = FlutterAppLifecycle.create();
    addTearDown(lifecycle.dispose);
    final seen = <AppLifecycleStatus>[];
    final subscription = lifecycle.changes.listen(seen.add);
    addTearDown(subscription.cancel);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.detached);
    await tester.pump();

    expect(seen.last, AppLifecycleStatus.detached);
    expect(lifecycle.current, AppLifecycleStatus.detached);
  });

  test('LoggedError describes the logged message', () {
    expect(const LoggedError('boom').toString(), 'LoggedError: boom');
    expect(const LoggedError('boom').message, 'boom');
  });
}

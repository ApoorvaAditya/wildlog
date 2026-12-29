import 'package:app_permissions/app_permissions.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:permission_handler_platform_interface/permission_handler_platform_interface.dart'
    as ph;
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

/// A scripted platform: answers per permission and records the calls.
final class _FakePlatform extends ph.PermissionHandlerPlatform
    with MockPlatformInterfaceMixin {
  ph.PermissionStatus Function(ph.Permission) statusOf = (_) =>
      ph.PermissionStatus.denied;
  ph.PermissionStatus Function(ph.Permission) requestResult = (_) =>
      ph.PermissionStatus.granted;
  bool fail = false;
  bool settingsOpened = false;
  final List<ph.Permission> asked = [];

  @override
  Future<ph.PermissionStatus> checkPermissionStatus(
    ph.Permission permission,
  ) async {
    if (fail) throw StateError('platform');
    return statusOf(permission);
  }

  @override
  Future<Map<ph.Permission, ph.PermissionStatus>> requestPermissions(
    List<ph.Permission> permissions,
  ) async {
    if (fail) throw StateError('platform');
    asked.addAll(permissions);
    return {for (final p in permissions) p: requestResult(p)};
  }

  @override
  Future<bool> openAppSettings() async {
    if (fail) throw StateError('platform');
    return settingsOpened = true;
  }
}

void main() {
  late _FakePlatform platform;
  const service = PermissionHandlerService();

  setUp(() {
    platform = _FakePlatform();
    ph.PermissionHandlerPlatform.instance = platform;
  });

  test('every app permission maps to its own platform permission', () async {
    final seen = <ph.Permission>{};
    platform.statusOf = (p) {
      seen.add(p);
      return ph.PermissionStatus.granted;
    };
    for (final permission in AppPermission.values) {
      await service.status(permission);
    }
    expect(seen, hasLength(AppPermission.values.length));
  });

  test('every platform status maps to an outcome', () async {
    final expected = {
      ph.PermissionStatus.granted: PermissionOutcome.granted,
      ph.PermissionStatus.provisional: PermissionOutcome.granted,
      ph.PermissionStatus.denied: PermissionOutcome.denied,
      ph.PermissionStatus.permanentlyDenied:
          PermissionOutcome.permanentlyDenied,
      ph.PermissionStatus.restricted: PermissionOutcome.restricted,
      ph.PermissionStatus.limited: PermissionOutcome.limited,
    };
    expect(expected.keys.toSet(), ph.PermissionStatus.values.toSet());
    for (final MapEntry(key: status, value: outcome) in expected.entries) {
      platform.statusOf = (_) => status;
      expect(
        await service.status(AppPermission.camera),
        right<PermissionFailure, PermissionOutcome>(outcome),
        reason: '$status',
      );
    }
  });

  test('request asks the platform and reports the outcome', () async {
    platform.requestResult = (_) => ph.PermissionStatus.permanentlyDenied;
    expect(
      await service.request(AppPermission.microphone),
      right<PermissionFailure, PermissionOutcome>(
        PermissionOutcome.permanentlyDenied,
      ),
    );
    expect(platform.asked, [ph.Permission.microphone]);
  });

  test('openSettings reports whether settings opened', () async {
    expect(await service.openSettings(), right<PermissionFailure, bool>(true));
    expect(platform.settingsOpened, isTrue);
  });

  test(
    'platform errors become an unavailable failure, never an exception',
    () async {
      platform.fail = true;
      const unavailable = PermissionFailure.unavailable();
      expect(
        await service.status(AppPermission.camera),
        left<PermissionFailure, PermissionOutcome>(unavailable),
      );
      expect(
        await service.request(AppPermission.camera),
        left<PermissionFailure, PermissionOutcome>(unavailable),
      );
      expect(
        await service.openSettings(),
        left<PermissionFailure, bool>(unavailable),
      );
    },
  );

  test('opt-in registers the service', () async {
    final getIt = GetIt.asNewInstance();
    initPermissionsPackage();
    await AppPermissionsPackageModule().init(GetItHelper(getIt));
    expect(getIt<PermissionService>(), isA<PermissionHandlerService>());
  });
}

import 'package:app_permissions/src/permission_service.dart';
import 'package:app_permissions/src/permission_types.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart' as ph;

/// [PermissionService] backed by `permission_handler`.
@LazySingleton(as: PermissionService)
final class PermissionHandlerService implements PermissionService {
  /// Creates the service.
  const new();

  @override
  Future<Either<PermissionFailure, PermissionOutcome>> status(
    AppPermission permission,
  ) => _guard(() async => _outcome(await _permission(permission).status));

  @override
  Future<Either<PermissionFailure, PermissionOutcome>> request(
    AppPermission permission,
  ) => _guard(() async => _outcome(await _permission(permission).request()));

  @override
  Future<Either<PermissionFailure, bool>> openSettings() =>
      _guard(ph.openAppSettings);

  Future<Either<PermissionFailure, T>> _guard<T>(
    Future<T> Function() action,
  ) async {
    try {
      return right(await action());
    } on Object {
      return left(const PermissionFailure.unavailable());
    }
  }

  ph.Permission _permission(AppPermission permission) => switch (permission) {
    AppPermission.camera => ph.Permission.camera,
    AppPermission.microphone => ph.Permission.microphone,
    AppPermission.photos => ph.Permission.photos,
    AppPermission.location => ph.Permission.locationWhenInUse,
    AppPermission.notifications => ph.Permission.notification,
    AppPermission.contacts => ph.Permission.contacts,
  };

  PermissionOutcome _outcome(ph.PermissionStatus status) => switch (status) {
    ph.PermissionStatus.granted ||
    ph.PermissionStatus.provisional => PermissionOutcome.granted,
    ph.PermissionStatus.denied => PermissionOutcome.denied,
    ph.PermissionStatus.permanentlyDenied =>
      PermissionOutcome.permanentlyDenied,
    ph.PermissionStatus.restricted => PermissionOutcome.restricted,
    ph.PermissionStatus.limited => PermissionOutcome.limited,
  };
}

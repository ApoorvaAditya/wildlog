import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

part 'account_deletion.freezed.dart';

/// The user's typed confirmation that they want the account deleted. It only
/// exists when what they typed matches the phrase they were asked to type
/// (ignoring case and surrounding spaces), so deleting without a deliberate
/// confirmation cannot be expressed.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class DeletionConfirmation with _$DeletionConfirmation {
  const new _();

  const factory _internal() = _DeletionConfirmation;

  /// `Some` when [typed] matches [expected] (which must itself not be blank).
  static Option<DeletionConfirmation> create({
    required String typed,
    required String expected,
  }) =>
      expected.trim().isNotEmpty &&
          typed.trim().toLowerCase() == expected.trim().toLowerCase()
      ? const Some(DeletionConfirmation._internal())
      : const None();
}

/// Why the account was not deleted.
@freezed
sealed class DeletionFailure with _$DeletionFailure {
  /// The server could not be reached; nothing was deleted, retry later.
  const factory unavailable() = DeletionUnavailable;

  /// The user must sign in again before the account can be deleted.
  const factory reauthenticationRequired() = DeletionReauthenticationRequired;

  /// The server refused or failed; nothing was deleted locally.
  const factory failed() = DeletionFailed;
}

/// What an account deletion achieved.
enum DeletionResult {
  /// The account and the local data are gone.
  deleted,

  /// The account is gone, but some local data could not be erased (it was
  /// logged). The user can be told it will disappear when the app is
  /// reinstalled.
  deletedLocalDataRemains,
}

/// Deletes the account on the server. Implemented by the app for its backend
/// (REST endpoint, Supabase, Firebase, ...). Never throws.
abstract interface class RemoteAccountDeleter {
  /// Asks the server to delete the signed-in user's account and its data.
  @useResult
  Future<Either<DeletionFailure, Unit>> deleteRemoteAccount();
}

/// Deletes an account the way the stores require: in the app, after a
/// deliberate confirmation, server first and local data second.
///
/// The order is the point. The server call needs the user's session, so
/// erasing local data (tokens) first would leave an account that can no
/// longer be deleted. If the server step fails, nothing local is touched and
/// the user can retry.
abstract interface class AccountDeletionFlow {
  /// Deletes the account after [confirmation] (taking it as an argument means
  /// the confirmation step cannot be skipped).
  @useResult
  Future<Either<DeletionFailure, DeletionResult>> delete(
    DeletionConfirmation confirmation,
  );
}

/// [AccountDeletionFlow] over a [RemoteAccountDeleter] and a
/// [LocalDataEraser].
@LazySingleton(as: AccountDeletionFlow)
final class DefaultAccountDeletionFlow implements AccountDeletionFlow {
  /// Creates the flow.
  const new(this._remote, this._local, this._logger);

  final RemoteAccountDeleter _remote;
  final LocalDataEraser _local;
  final AppLogger _logger;

  @override
  Future<Either<DeletionFailure, DeletionResult>> delete(
    DeletionConfirmation confirmation,
  ) async {
    final remote = await _remote.deleteRemoteAccount();
    if (remote.isLeft()) {
      return remote.map((_) => DeletionResult.deleted);
    }
    final local = await _local.erase();
    if (local.isLeft()) {
      _logger.warning('Account deleted, but some local data remains');
      return right(DeletionResult.deletedLocalDataRemains);
    }
    return right(DeletionResult.deleted);
  }
}

import 'package:app_core/src/logging/app_logger.dart';
import 'package:app_core/src/storage/key_value_storage_factory.dart';
import 'package:app_core/src/storage/secure_storage.dart';
import 'package:app_core/src/storage/storage_namespace.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'local_data_eraser.freezed.dart';

/// Why erasing local data did not fully succeed.
@freezed
sealed class ErasureFailure with _$ErasureFailure {
  /// Some stored data could not be removed.
  const factory incomplete() = ErasureIncomplete;
}

/// Removes data the app stored on the device (account deletion, "delete my
/// data", sign-out on a shared device). Never throws.
abstract interface class LocalDataEraser {
  /// Erases everything this eraser is responsible for.
  @useResult
  Future<Either<ErasureFailure, Unit>> erase();
}

/// Runs several erasers. Every one is attempted even if an earlier one fails,
/// so a single broken store cannot leave the rest behind; the result is a
/// failure when any of them failed.
final class CompositeLocalDataEraser implements LocalDataEraser {
  /// Combines the given erasers.
  const new(this._erasers);

  final List<LocalDataEraser> _erasers;

  @override
  Future<Either<ErasureFailure, Unit>> erase() async {
    var allErased = true;
    for (final eraser in _erasers) {
      if ((await eraser.erase()).isLeft()) allErased = false;
    }
    return allErased ? right(unit) : left(const ErasureFailure.incomplete());
  }
}

/// Clears every listed key-value store and, when given, the secure storage.
///
/// Account deletion erases everything including secure storage; sign-out
/// erases only the stores of `StorageScope.user` and leaves secure storage to
/// the auth feature (it removes its own session).
///
/// The list of namespaces is explicit: the app passes its own
/// (`AppStorageNamespace.values`) plus those of the optional packages it
/// uses, so nothing is erased by accident and nothing is forgotten silently.
final class StorageDataEraser implements LocalDataEraser {
  /// Erases [namespaces] (opened through [factory]) and, when [secure] is
  /// `Some`, that storage too.
  const new({
    required this.factory,
    required this.secure,
    required this.namespaces,
    required this.logger,
  });

  /// Opens the stores.
  final KeyValueStorageFactory factory;

  /// Tokens and credentials, when they are to be erased too.
  final Option<SecureStorage> secure;

  /// The stores to clear.
  final List<StorageNamespace> namespaces;

  /// Receives the reason when something could not be erased.
  final AppLogger logger;

  @override
  Future<Either<ErasureFailure, Unit>> erase() async {
    var allErased = true;

    void failed(String what, [Object? error, StackTrace? stackTrace]) {
      allErased = false;
      logger.error(
        'Could not erase $what',
        error: error,
        stackTrace: stackTrace,
      );
    }

    for (final namespace in namespaces) {
      final what = 'the ${namespace.storageName} store';
      try {
        // Opening can fail (it is the typestate constructor of the store).
        final store = await factory.open(namespace);
        if ((await store.clear()).isLeft()) failed(what);
      } on Object catch (error, stackTrace) {
        failed(what, error, stackTrace);
      }
    }
    if (secure case Some(value: final storage)) {
      if ((await storage.clear()).isLeft()) failed('secure storage');
    }
    return allErased ? right(unit) : left(const ErasureFailure.incomplete());
  }
}

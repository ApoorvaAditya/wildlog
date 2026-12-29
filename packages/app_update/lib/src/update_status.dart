import 'package:app_core/app_core.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_status.freezed.dart';

/// Where the installed app stands against the store. Exhaustive, so the UI
/// must handle every case.
@freezed
sealed class UpdateStatus with _$UpdateStatus {
  /// The installed version is the newest the store offers.
  const factory upToDate() = UpToDate;

  /// A newer [latest] version exists; the user may postpone it.
  const factory available(AppVersion latest) = UpdateAvailable;

  /// The installed version is too old to keep using (below the policy's
  /// minimum, or flagged critical in the store listing). [latest] is the
  /// store version when it is known.
  const factory required(Option<AppVersion> latest) = UpdateRequired;

  /// The store could not be reached or does not list this app (offline,
  /// sideloaded or debug build, a platform without a store). Never a reason
  /// to block the user.
  const factory unknown() = UpdateUnknown;
}

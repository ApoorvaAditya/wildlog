import 'package:app_share/src/share_anchor.dart';
import 'package:app_share/src/share_content.dart';
import 'package:fpdart/fpdart.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_service.freezed.dart';

/// What happened to a share request.
enum ShareOutcome {
  /// The user picked a target.
  shared,

  /// The user closed the share sheet.
  dismissed,

  /// The content was handed to the platform but the result is not reported
  /// (web, some desktops, some Android targets).
  unknown,
}

/// Why sharing failed.
@freezed
sealed class ShareFailure with _$ShareFailure {
  /// The platform could not show a share sheet.
  const factory unavailable() = ShareUnavailable;
}

/// Opens the system share sheet. Never throws.
abstract interface class ShareService {
  /// Shares [content], pointing the sheet at [anchor].
  @useResult
  Future<Either<ShareFailure, ShareOutcome>> shareText(
    ShareText content,
    ShareAnchor anchor,
  );

  /// Shares [link], pointing the sheet at [anchor].
  @useResult
  Future<Either<ShareFailure, ShareOutcome>> shareLink(
    ShareLink link,
    ShareAnchor anchor,
  );

  /// Shares [image] and its text, pointing the sheet at [anchor].
  @useResult
  Future<Either<ShareFailure, ShareOutcome>> shareImage(
    ShareImage image,
    ShareAnchor anchor,
  );
}

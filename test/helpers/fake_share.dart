import 'package:app_share/app_share.dart';
import 'package:fpdart/fpdart.dart';

/// Stands in for the share sheet: keeps what it was asked to share and
/// answers with [result].
class FakeShareService implements ShareService {
  /// What every share answers.
  Either<ShareFailure, ShareOutcome> result = right(ShareOutcome.shared);

  /// The images shared, oldest first.
  final List<ShareImage> images = [];

  @override
  Future<Either<ShareFailure, ShareOutcome>> shareImage(
    ShareImage image,
    ShareAnchor anchor,
  ) async {
    images.add(image);
    return result;
  }

  @override
  Future<Either<ShareFailure, ShareOutcome>> shareLink(
    ShareLink link,
    ShareAnchor anchor,
  ) async => result;

  @override
  Future<Either<ShareFailure, ShareOutcome>> shareText(
    ShareText content,
    ShareAnchor anchor,
  ) async => result;
}

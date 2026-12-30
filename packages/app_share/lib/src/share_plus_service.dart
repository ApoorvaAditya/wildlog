import 'package:app_share/src/share_anchor.dart';
import 'package:app_share/src/share_content.dart';
import 'package:app_share/src/share_service.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:meta/meta.dart';
import 'package:share_plus/share_plus.dart';

/// [ShareService] backed by `share_plus`.
@LazySingleton(as: ShareService)
final class SharePlusShareService implements ShareService {
  /// Uses the platform's share sheet.
  new() : _share = SharePlus.instance;

  /// Uses a prepared `SharePlus` (tests).
  @visibleForTesting
  const new withShare(this._share);

  final SharePlus _share;

  @override
  Future<Either<ShareFailure, ShareOutcome>> shareText(
    ShareText content,
    ShareAnchor anchor,
  ) => _run(
    ShareParams(
      text: content.text,
      subject: content.subject.toNullable(),
      sharePositionOrigin: anchor.rect,
    ),
  );

  @override
  Future<Either<ShareFailure, ShareOutcome>> shareLink(
    ShareLink link,
    ShareAnchor anchor,
  ) => _run(ShareParams(uri: link.url.uri, sharePositionOrigin: anchor.rect));

  @override
  Future<Either<ShareFailure, ShareOutcome>> shareImage(
    ShareImage image,
    ShareAnchor anchor,
  ) => _run(
    ShareParams(
      files: [
        XFile.fromData(image.png, mimeType: 'image/png', name: image.fileName),
      ],
      fileNameOverrides: [image.fileName],
      text: image.text.map((t) => t.text).toNullable(),
      subject: image.text.flatMap((t) => t.subject).toNullable(),
      sharePositionOrigin: anchor.rect,
    ),
  );

  Future<Either<ShareFailure, ShareOutcome>> _run(ShareParams params) async {
    try {
      final result = await _share.share(params);
      return right(switch (result.status) {
        ShareResultStatus.success => ShareOutcome.shared,
        ShareResultStatus.dismissed => ShareOutcome.dismissed,
        ShareResultStatus.unavailable => ShareOutcome.unknown,
      });
    } on Object {
      return left(const ShareFailure.unavailable());
    }
  }
}

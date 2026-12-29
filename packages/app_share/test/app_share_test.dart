import 'package:app_core/app_core.dart';
import 'package:app_share/app_share.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:share_plus/share_plus.dart';
import 'package:share_plus_platform_interface/share_plus_platform_interface.dart';

class _FakePlatform extends SharePlatform {
  final shared = <ShareParams>[];
  ShareResultStatus status = ShareResultStatus.success;
  Exception? error;

  @override
  Future<ShareResult> share(ShareParams params) async {
    if (error != null) throw error!;
    shared.add(params);
    return ShareResult('', status);
  }
}

ShareAnchor anchor() =>
    ShareAnchor.fromRect(const Rect.fromLTWH(10, 20, 30, 40))!;

void main() {
  group('ShareText', () {
    test('is trimmed, 1 to 10000 characters', () {
      expect(
        ShareText.create('  hello ').getOrElse((f) => fail('$f')).text,
        'hello',
      );
      expect(ShareText.create(' ').isLeft(), isTrue);
      expect(ShareText.create('a' * 10000).isRight(), isTrue);
      expect(ShareText.create('a' * 10001).isLeft(), isTrue);
    });

    test('an optional subject is trimmed, non-blank, at most 200', () {
      final ok = ShareText.create(
        'x',
        subject: const Some(' Subject '),
      ).getOrElse((f) => fail('$f'));
      expect(ok.subject, const Some('Subject'));
      expect(ShareText.create('x', subject: const Some(' ')).isLeft(), isTrue);
      expect(ShareText.create('x', subject: Some('a' * 201)).isLeft(), isTrue);
      expect(ShareText.create('x', subject: Some('a' * 200)).isRight(), isTrue);
    });
  });

  group('ShareAnchor', () {
    test('needs a finite, non-empty rectangle', () {
      expect(ShareAnchor.fromRect(Rect.zero), isNull);
      expect(ShareAnchor.fromRect(const Rect.fromLTWH(0, 0, 0, 10)), isNull);
      expect(ShareAnchor.fromRect(const Rect.fromLTWH(0, 0, 10, 0)), isNull);
      expect(
        ShareAnchor.fromRect(const Rect.fromLTWH(0, 0, double.infinity, 5)),
        isNull,
      );
      expect(ShareAnchor.fromRect(const Rect.fromLTWH(1, 2, 3, 4)), isNotNull);
    });

    testWidgets('of(context) is the widget box once laid out', (tester) async {
      late BuildContext inner;
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: MediaQuery(
            data: const MediaQueryData(size: Size(400, 800)),
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 50, top: 60),
                child: SizedBox(
                  width: 100,
                  height: 30,
                  child: Builder(
                    builder: (context) {
                      inner = context;
                      return const SizedBox.expand();
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      expect(ShareAnchor.of(inner).rect, const Rect.fromLTWH(50, 60, 100, 30));
    });

    testWidgets('of(context) falls back to the screen centre', (tester) async {
      late BuildContext context;
      late ShareAnchor anchor;
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(size: Size(400, 800)),
          child: Builder(
            builder: (c) {
              context = c;
              // Built but not laid out yet: no usable render box.
              anchor = ShareAnchor.of(c);
              return const SizedBox();
            },
          ),
        ),
      );
      expect(context, isNotNull);
      expect(anchor.rect.center, const Offset(200, 400));
      expect(anchor.rect.width, 1);
    });
  });

  group('SharePlusShareService', () {
    late _FakePlatform platform;
    late SharePlusShareService service;

    setUp(() {
      platform = _FakePlatform();
      service = SharePlusShareService.withShare(SharePlus.custom(platform));
    });

    test('shares text with its subject, anchored', () async {
      final text = ShareText.create(
        'Look',
        subject: const Some('Hi'),
      ).getOrElse((f) => fail('$f'));
      expect(
        await service.shareText(text, anchor()),
        right<ShareFailure, ShareOutcome>(ShareOutcome.shared),
      );
      final params = platform.shared.single;
      expect(params.text, 'Look');
      expect(params.subject, 'Hi');
      expect(params.sharePositionOrigin, anchor().rect);
    });

    test('shares a link', () async {
      final link = ShareLink(
        HttpUrl.create('https://example.com/x').getOrElse((f) => fail('$f')),
      );
      await service.shareLink(link, anchor());
      expect(platform.shared.single.uri, Uri.parse('https://example.com/x'));
      expect(platform.shared.single.text, isNull);
    });

    test('maps every outcome', () async {
      final text = ShareText.create('x').getOrElse((f) => fail('$f'));
      for (final (status, outcome) in [
        (ShareResultStatus.success, ShareOutcome.shared),
        (ShareResultStatus.dismissed, ShareOutcome.dismissed),
        (ShareResultStatus.unavailable, ShareOutcome.unknown),
      ]) {
        platform.status = status;
        expect(
          await service.shareText(text, anchor()),
          right<ShareFailure, ShareOutcome>(outcome),
        );
      }
    });

    test('a platform error is unavailable, never an exception', () async {
      platform.error = Exception('no sheet');
      final text = ShareText.create('x').getOrElse((f) => fail('$f'));
      expect(
        await service.shareText(text, anchor()),
        left<ShareFailure, ShareOutcome>(const ShareFailure.unavailable()),
      );
    });

    test('the default constructor uses the platform instance', () {
      expect(SharePlusShareService(), isA<ShareService>());
    });
  });

  test('opt-in registers the service', () async {
    initSharePackage();
    final getIt = GetIt.asNewInstance();
    await AppSharePackageModule().init(GetItHelper(getIt));
    expect(getIt<ShareService>(), isA<SharePlusShareService>());
    await getIt.reset();
  });
}

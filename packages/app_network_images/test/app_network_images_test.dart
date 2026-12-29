import 'package:app_core/app_core.dart';
import 'package:app_network_images/app_network_images.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart' show GetItHelper;
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';

/// A cache manager whose every download fails (no network, no disk), which
/// is enough to see the placeholder first and the error state after.
class _FailingCacheManager extends Mock implements BaseCacheManager {
  @override
  Stream<FileResponse> getFileStream(
    String url, {
    String? key,
    Map<String, String>? headers,
    bool? withProgress,
  }) => Stream.error(StateError('offline'));
}

HttpUrl url() =>
    HttpUrl.create('https://example.com/a.png').getOrElse((f) => fail('$f'));

ImageSemantics described(String text) =>
    ImageSemantics.described(text).getOrElse((f) => fail('$f'));

Future<void> pump(WidgetTester tester, Widget image) => tester.pumpWidget(
  MaterialApp(
    home: Scaffold(body: Center(child: image)),
  ),
);

void main() {
  group('ImageSemantics', () {
    test('a description is trimmed, 1 to 150 characters', () {
      expect(
        described('  A cat  ').runtimeType,
        ImageSemantics.described('A cat')
            .getOrElse((f) => fail('$f'))
            .runtimeType,
      );
      expect(ImageSemantics.described('').isLeft(), isTrue);
      expect(ImageSemantics.described('   ').isLeft(), isTrue);
      expect(ImageSemantics.described('x' * 150).isRight(), isTrue);
      expect(ImageSemantics.described('x' * 151).isLeft(), isTrue);
    });
  });

  group('AppNetworkImage', () {
    testWidgets('a described image is one labelled image node', (tester) async {
      final semantics = tester.ensureSemantics();
      await pump(
        tester,
        AppNetworkImage(
          url: url(),
          semantics: described('A cat'),
          cacheManager: _FailingCacheManager(),
        ),
      );
      expect(find.bySemanticsLabel('A cat'), findsOneWidget);
      expect(
        tester.getSemantics(find.bySemanticsLabel('A cat')),
        matchesSemantics(label: 'A cat', isImage: true),
      );
      semantics.dispose();
    });

    testWidgets('a decorative image is hidden from screen readers', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await pump(
        tester,
        AppNetworkImage(
          url: url(),
          semantics: ImageSemantics.decorative,
          cacheManager: _FailingCacheManager(),
        ),
      );
      expect(find.byType(ExcludeSemantics), findsWidgets);
      expect(find.bySemanticsLabel(RegExp('.+')), findsNothing);
      semantics.dispose();
    });

    testWidgets('shows a placeholder first, then the error state', (
      tester,
    ) async {
      await pump(
        tester,
        AppNetworkImage(
          url: url(),
          semantics: ImageSemantics.decorative,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          cacheManager: _FailingCacheManager(),
        ),
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      expect(find.byIcon(Icons.broken_image_outlined), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);
    });
  });

  test('opt-in module initialises', () async {
    final getIt = GetIt.asNewInstance();
    initNetworkImagesPackage();
    await expectLater(
      Future.sync(
        () => AppNetworkImagesPackageModule().init(GetItHelper(getIt)),
      ),
      completes,
    );
  });
}

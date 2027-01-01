import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:app_share/app_share.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/design_system/adaptive_buttons.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_status.dart';
import 'package:wildlog/features/parks/presentation/bloc/parks_bloc.dart';
import 'package:wildlog/features/stats/presentation/widgets/map_poster.dart';
import 'package:wildlog/features/stats/presentation/widgets/share_map_button.dart';
import 'package:wildlog/theme/app_theme.dart';

import '../../../helpers/fake_share.dart';
import '../../parks/helpers.dart';
import '../../parks/presentation/pages/parks_test_app.dart';

/// Waits, on the real clock, until the picture reaches [share], since drawing
/// and encoding it is real work.
Future<void> _settle(WidgetTester tester, FakeShareService share) async {
  await tester.pump();
  for (var i = 0; i < 40 && share.images.isEmpty; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pump();
  }
  await tester.pump();
}

/// The width and height of [png], and how many colours are in it.
Future<(int, int, int)> _measure(WidgetTester tester, List<int> png) async {
  final measured = await tester.runAsync(() async {
    final codec = await ui.instantiateImageCodec(Uint8List.fromList(png));
    final image = (await codec.getNextFrame()).image;
    final pixels = await image.toByteData();
    final colors = <int>{
      if (pixels != null)
        for (var i = 0; i < pixels.lengthInBytes; i += 4) pixels.getUint32(i),
    };
    final result = (image.width, image.height, colors.length);
    image.dispose();
    codec.dispose();
    return result;
  });
  return measured ?? (0, 0, 0);
}

void main() {
  late FakeShareService share;
  setUp(() => share = FakeShareService());

  final loaded = loadedOf({
    'zion': ParkStatus.completed,
    'yosemite': ParkStatus.needToGoBack,
  });

  Future<void> pump(
    WidgetTester tester, {
    ParksState? state,
    ThemeData? theme,
  }) => pumpParksPage(
    tester,
    Scaffold(
      body: Center(child: ShareMapButton(share: share)),
    ),
    bloc: parksBlocWith(state ?? loaded),
    theme: theme,
  );

  final button = find.byType(AdaptiveIconButton);

  testWidgets('shares the map as a picture with its text', (tester) async {
    await pump(tester);
    await tester.tap(button);
    await _settle(tester, share);
    final image = share.images.single;
    expect(image.fileName, 'wildlog-map.png');
    expect(image.png.take(8), ShareImage.pngSignature);
    expect(
      image.text.map((t) => t.text),
      const Some('2 of 3 parks, logged with Wildlog'),
    );
    // Nothing is left behind, and nothing was shown.
    expect(find.byType(MapPoster), findsNothing);
    expect(find.text("Sharing isn't available here."), findsNothing);
  });

  testWidgets('draws the same whole picture on a small screen with big text', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(button);
    await _settle(tester, share);
    final (width, height, colors) = await _measure(
      tester,
      share.images.single.png,
    );
    expect(width, 1080);
    expect(height, greaterThan(600));
    expect(colors, greaterThan(2));

    share.images.clear();
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(320, 300);
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await _settle(tester, share);
    final small = await _measure(tester, share.images.single.png);
    expect((small.$1, small.$2), (width, height));
  });

  testWidgets('is off while it works', (tester) async {
    await pump(tester, theme: ThemeData(platform: TargetPlatform.iOS));
    final tapped = tester.widget<AdaptiveIconButton>(button);
    tapped.onPressed?.call();
    await tester.pump();
    expect(tester.widget<AdaptiveIconButton>(button).onPressed, isNull);
    await _settle(tester, share);
    expect(tester.widget<AdaptiveIconButton>(button).onPressed, isNotNull);
    // Lets the native button's own timers run out.
    await tester.pumpAndSettle(const Duration(seconds: 1));
  });

  testWidgets('says when the map could not be shared', (tester) async {
    share.result = left(const ShareFailure.unavailable());
    await pump(tester, theme: AppTheme.dark());
    await tester.tap(button);
    await _settle(tester, share);
    expect(find.text("Sharing isn't available here."), findsOneWidget);
  });

  testWidgets('finishes quietly once the button is gone', (tester) async {
    share.result = left(const ShareFailure.unavailable());
    await pump(tester);
    tester.widget<AdaptiveIconButton>(button).onPressed?.call();
    await tester.pumpWidget(const SizedBox());
    await _settle(tester, share);
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows nothing before the parks are loaded', (tester) async {
    await pump(tester, state: const ParksState.loading());
    expect(button, findsNothing);
  });
}

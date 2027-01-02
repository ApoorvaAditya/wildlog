import 'dart:math' as math;
import 'dart:ui' as ui show Image, VertexMode, Vertices;

import 'package:flutter/semantics.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_photo.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The picture of a park across the top of its page, fading into the ground
/// below. Who took it is said at the foot of the page. It is bundled with the
/// app (ADR 26).
///
/// The picture goes on behind the status bar, which would cover what it is
/// about. Half the height of the bar comes from making the picture that much
/// larger, and half from drawing out its upper part, so that its subject stays
/// below the bar.
class ParkPhotoHeader extends StatelessWidget {
  /// Shows the picture of the park with id [parkId].
  const new({
    required this.parkId,
    required this.photo,
    required this.topInset,
    required this.onMissing,
    super.key,
  });

  /// Whose picture it is; it names the file.
  final ParkId parkId;

  /// What the picture shows.
  final ParkPhoto photo;

  /// How high the status bar is. Given, as a page below an app bar is not
  /// told.
  final double topInset;

  /// Called when the file cannot be shown.
  final VoidCallback onMissing;

  /// The tallest the picture gets, on a wide screen.
  static const double maxHeight = 420;

  /// The width of the bundled files; decoding wider gains nothing.
  static const int _sourceWidth = 1200;

  /// Where the file of the park with id [parkId] is.
  static String assetOf(ParkId parkId) =>
      'assets/parks/photos/${parkId.value}.jpg';

  /// How tall the picture is on a screen [width] wide: 3 to 2, as the files
  /// are, up to [maxHeight].
  static double heightFor(double width) => math.min(width * 2 / 3, maxHeight);

  @override
  Widget build(BuildContext context) {
    final ground = context.colorScheme.surface;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = heightFor(width);
        final full = topInset + height;
        final pixels = (full * 3 / 2 * MediaQuery.devicePixelRatioOf(context))
            .round();
        // The picture itself fades, so the contour lines show through.
        return ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (bounds) => LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ground, ground, ground.withValues(alpha: 0)],
            stops: [0, (topInset + height * 0.65) / full, 1],
          ).createShader(bounds),
          child: Semantics(
            // Apart from the credit.
            container: true,
            image: true,
            // Park data is English, whatever the app's language.
            attributedLabel: AttributedString(
              photo.alt,
              attributes: [
                LocaleStringAttribute(
                  range: TextRange(start: 0, end: photo.alt.length),
                  locale: ParkNameText.dataLocale,
                ),
              ],
            ),
            child: _DrawnOutPicture(
              // Another file is another picture, loaded anew.
              key: ValueKey((parkId, pixels)),
              asset: assetOf(parkId),
              cacheWidth: math.min(pixels, _sourceWidth),
              size: Size(width, full),
              extra: topInset / 2,
              onMissing: onMissing,
            ),
          ),
        );
      },
    );
  }
}

/// The picture [asset], covering [size], of which [extra] is drawn out.
class _DrawnOutPicture extends HookWidget {
  const new({
    required this.asset,
    required this.cacheWidth,
    required this.size,
    required this.extra,
    required this.onMissing,
    super.key,
  });

  final String asset;
  final int cacheWidth;
  final Size size;
  final double extra;
  final VoidCallback onMissing;

  @override
  Widget build(BuildContext context) {
    final picture = ResizeImage(
      AssetImage(asset, bundle: DefaultAssetBundle.of(context)),
      width: cacheWidth,
    );
    final configuration = createLocalImageConfiguration(context);
    final shown = useState<ImageInfo?>(null);
    useEffect(() {
      ImageInfo? held;
      final stream = picture.resolve(configuration);
      final listener = ImageStreamListener((info, _) {
        // A still picture comes once.
        held = info;
        shown.value = info;
      }, onError: (_, _) => onMissing());
      stream.addListener(listener);
      return () {
        stream.removeListener(listener);
        held?.dispose();
      };
    }, const []);
    return CustomPaint(
      size: size,
      painter: switch (shown.value) {
        ImageInfo(:final image) => DrawnOutPicturePainter(
          image: image,
          extra: extra,
        ),
        null => null,
      },
    );
  }
}

/// Paints a picture over the whole of its area, [extra] taller than it is: the
/// upper part is drawn out, most at the edge and ever less further down.
class DrawnOutPicturePainter extends CustomPainter {
  /// Creates the painter of [image].
  const new({required this.image, required this.extra});

  /// The picture.
  final ui.Image image;

  /// How much height is made up.
  final double extra;

  /// The share of the picture, from the top, that is drawn out.
  static const double _part = 0.36;

  /// In how many straight steps that is done.
  static const int _steps = 24;

  @override
  void paint(Canvas canvas, Size size) {
    final height = size.height - extra;
    final source = Size(image.width.toDouble(), image.height.toDouble());
    final cut = Alignment.center.inscribe(
      applyBoxFit(BoxFit.cover, source, Size(size.width, height)).source,
      Offset.zero & source,
    );
    final part = height * _part;
    final drawn = part + extra;
    final rows = [
      for (var i = 0; i <= _steps; i++)
        if (i / _steps case final t)
          // As steep as the rest of the picture where the two meet.
          (y: t * drawn, from: (extra * t + part - extra) * t),
      (y: size.height, from: height),
    ];
    canvas.drawVertices(
      ui.Vertices(
        ui.VertexMode.triangleStrip,
        [
          for (final (:y, from: _) in rows) ...[
            Offset(0, y),
            Offset(size.width, y),
          ],
        ],
        textureCoordinates: [
          for (final (y: _, :from) in rows)
            if (cut.top + from / height * cut.height case final y) ...[
              Offset(cut.left, y),
              Offset(cut.right, y),
            ],
        ],
      ),
      BlendMode.src,
      Paint()
        ..shader = ImageShader(
          image,
          TileMode.clamp,
          TileMode.clamp,
          Matrix4.identity().storage,
          filterQuality: FilterQuality.medium,
        ),
    );
  }

  @override
  bool shouldRepaint(DrawnOutPicturePainter oldDelegate) =>
      oldDelegate.image != image || oldDelegate.extra != extra;
}

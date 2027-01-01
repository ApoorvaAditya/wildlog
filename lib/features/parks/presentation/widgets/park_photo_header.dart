import 'dart:math' as math;
import 'dart:ui' show ImageFilter;

import 'package:flutter/semantics.dart';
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
/// about: the whole of it is below the bar, and melts into a blurred
/// reflection of its upper edge.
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

  /// How far down the picture is still melting into its blurred reflection
  /// behind the status bar, and how blurred that is.
  static const double _melt = 28;
  static const double _blur = 14;

  /// How much taller the reflection is than the picture, so that it is only
  /// of the sky at the very top and not of what stands below.
  static const double _stretch = 6;

  /// Where the file of the park with id [parkId] is.
  static String assetOf(ParkId parkId) =>
      'assets/parks/photos/${parkId.value}.jpg';

  /// How tall the picture is on a screen [width] wide: 3 to 2, as the files
  /// are, up to [maxHeight].
  static double heightFor(double width) => math.min(width * 2 / 3, maxHeight);

  @override
  Widget build(BuildContext context) {
    final ground = context.colorScheme.surface;
    final clear = ground.withValues(alpha: 0);
    final bar = topInset;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = heightFor(width);
        final pixels = (width * MediaQuery.devicePixelRatioOf(context)).round();
        final picture = Image.asset(
          assetOf(parkId),
          width: width,
          height: height,
          fit: BoxFit.cover,
          cacheWidth: math.min(pixels, _sourceWidth),
          excludeFromSemantics: true,
          errorBuilder: (context, error, stackTrace) {
            // The page cannot change while it is being built.
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (context.mounted) onMissing();
            });
            return const SizedBox.shrink();
          },
        );
        return SizedBox(
          height: bar + height,
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: bar + _melt,
                child: ClipRect(
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(
                      sigmaX: _blur,
                      sigmaY: _blur,
                      tileMode: TileMode.clamp,
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          top: bar - height,
                          child: Transform.scale(
                            alignment: Alignment.bottomCenter,
                            scaleY: _stretch,
                            child: Transform.flip(flipY: true, child: picture),
                          ),
                        ),
                        Positioned(top: bar, child: picture),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: bar),
                // The picture itself fades, so the contour lines show through.
                child: ShaderMask(
                  blendMode: BlendMode.dstIn,
                  shaderCallback: (bounds) => LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [clear, ground, ground, clear],
                    stops: [0, _melt / height, 0.65, 1],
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
                    child: picture,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

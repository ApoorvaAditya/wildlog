import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_id.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_photo.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/theme/theme_context.dart';

/// The picture of a park across the top of its page, fading into the ground
/// below, with a shade above so that the status bar and back button read on
/// any picture. It is bundled with the app (ADR 26).
class ParkPhotoHeader extends StatelessWidget {
  /// Shows the picture of the park with id [parkId].
  const new({
    required this.parkId,
    required this.photo,
    required this.onMissing,
    super.key,
  });

  /// Whose picture it is; it names the file.
  final ParkId parkId;

  /// What the picture shows.
  final ParkPhoto photo;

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
    final clear = ground.withValues(alpha: 0);
    final bar = MediaQuery.paddingOf(context).top;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final pixels = (width * MediaQuery.devicePixelRatioOf(context)).round();
        return SizedBox(
          height: heightFor(width),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // The picture itself fades, so the contour lines show through.
              ShaderMask(
                blendMode: BlendMode.dstIn,
                shaderCallback: (bounds) => LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [ground, ground, clear],
                  stops: const [0, 0.65, 1],
                ).createShader(bounds),
                child: Semantics(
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
                  child: Image.asset(
                    assetOf(parkId),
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
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: SizedBox(
                  height: bar,
                  width: width,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [ground.withValues(alpha: 0.75), clear],
                      ),
                    ),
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

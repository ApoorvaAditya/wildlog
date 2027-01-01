import 'dart:math' as math;

import 'package:flutter/semantics.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/entities/park.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_photo_header.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_stamp_painter.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A park's photo as a postage stamp [side] across, which opens the park.
/// Screen readers get the park's name and what the photo shows, as a picture
/// is never shown without its description (ADR 29). A park without a photo
/// has a drawn one in the same frame.
class ParkPhotoStamp extends HookWidget {
  /// Shows the stamp of [park], printed on the paper of [inks].
  const new({
    required this.park,
    required this.side,
    required this.inks,
    required this.onTap,
    this.hasName = false,
    super.key,
  });

  /// Whose stamp it is.
  final Park park;

  /// How wide and high the stamp is.
  final double side;

  /// The paper (`surface`) and the inks of the drawn picture.
  final ColorScheme inks;

  /// Called on tap.
  final VoidCallback onTap;

  /// Whether the park's name is written below.
  final bool hasName;

  /// The white edge around the picture, as a share of [side].
  static const double _margin = 0.09;

  /// The bundled files are 3 to 2, and a square of one is cut from it: the
  /// file is decoded wider than the square, or it would be too low.
  static const double _aspect = 1.5;

  /// The width of the bundled files; decoding wider gains nothing.
  static const int _sourceWidth = 1200;

  @override
  Widget build(BuildContext context) {
    final isMissing = useState(false);
    final photo = isMissing.value ? const None() : park.photo;
    final label = photo.match(
      () => park.name.value,
      (photo) => '${park.name.value}. ${photo.alt}',
    );
    final inner = side * (1 - 2 * _margin);
    final drawn = CustomPaint(
      size: Size.square(inner),
      painter: StampScenePainter(inks: inks),
    );
    final picture = photo.match(
      () => drawn,
      (_) => Image.asset(
        ParkPhotoHeader.assetOf(park.id),
        width: inner,
        height: inner,
        fit: BoxFit.cover,
        cacheWidth: math.min(
          (inner * _aspect * MediaQuery.devicePixelRatioOf(context)).ceil(),
          _sourceWidth,
        ),
        excludeFromSemantics: true,
        errorBuilder: (context, error, stackTrace) {
          // The stamp cannot change while it is being built.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) isMissing.value = true;
          });
          return drawn;
        },
      ),
    );
    return MergeSemantics(
      child: Semantics(
        button: true,
        // Park data is English, whatever the app's language.
        attributedLabel: AttributedString(
          label,
          attributes: [
            LocaleStringAttribute(
              range: TextRange(start: 0, end: label.length),
              locale: ParkNameText.dataLocale,
            ),
          ],
        ),
        hint: context.l10n.parkOpenHint,
        child: InkWell(
          onTap: onTap,
          splashFactory: NoSplash.splashFactory,
          borderRadius: BorderRadius.circular(8),
          child: ExcludeSemantics(
            child: SizedBox(
              width: side,
              child: Column(
                spacing: context.spacing.xs,
                children: [
                  CustomPaint(
                    painter: PerforatedPaperPainter(color: inks.surface),
                    child: Padding(
                      padding: EdgeInsets.all(side * _margin),
                      child: picture,
                    ),
                  ),
                  if (hasName)
                    DefaultTextStyle.merge(
                      textAlign: TextAlign.center,
                      style: context.textTheme.bodySmall?.copyWith(
                        color: context.colorScheme.onSurface,
                      ),
                      child: ParkNameText(park),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The drawn picture of a park without a photo: two peaks under a sun.
class StampScenePainter extends CustomPainter {
  /// Creates the painter, in the colours of [inks].
  const new({required this.inks});

  /// The colours it draws with.
  final ColorScheme inks;

  @override
  void paint(Canvas canvas, Size size) {
    Offset at(double x, double y) => Offset(x * size.width, y * size.height);
    Path peaks(List<Offset> points) => Path()..addPolygon(points, true);
    canvas
      ..drawRect(
        Offset.zero & size,
        Paint()..color = inks.secondary.withValues(alpha: 0.18),
      )
      ..drawCircle(
        at(0.7, 0.28),
        size.width * 0.13,
        Paint()..color = inks.primary,
      )
      ..drawPath(
        peaks([at(0, 0.72), at(0.34, 0.34), at(0.78, 1), at(0, 1)]),
        Paint()..color = inks.secondary,
      )
      ..drawPath(
        peaks([at(0.3, 1), at(0.72, 0.52), at(1, 0.8), at(1, 1)]),
        Paint()..color = inks.onSurface,
      );
  }

  @override
  bool shouldRepaint(StampScenePainter oldDelegate) => oldDelegate.inks != inks;
}

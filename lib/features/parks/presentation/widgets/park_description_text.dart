import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wildlog/features/parks/domain/value_objects/park_description.dart';
import 'package:wildlog/features/parks/presentation/widgets/park_name_text.dart';
import 'package:wildlog/l10n/l10n.dart';
import 'package:wildlog/theme/theme_context.dart';

/// A park's description, cut to [shownLines] with "Read more" when it is
/// longer. It is park data, so it reads as English, left to right. Its lines
/// fill the width, except at large text, where that would tear holes in them.
///
/// It leaves the gap to what comes below: the foot of the button's target, or
/// as much without a button.
class ParkDescriptionText extends HookWidget {
  /// Shows [description].
  const new(this.description, {super.key});

  /// The words to show.
  final ParkDescription description;

  /// How many lines show before "Read more".
  static const int shownLines = 4;

  /// From this share of the normal text size, the right edge is ragged.
  static const double _raggedScale = 1.3;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isOpen = useState(false);
    // Measured and drawn with the same style, or the button could be wrong.
    var style = DefaultTextStyle.of(context).style
        .merge(context.textTheme.bodyLarge);
    if (MediaQuery.boldTextOf(context)) {
      style = style.copyWith(fontWeight: FontWeight.bold);
    }
    final scaler = MediaQuery.textScalerOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final painter = TextPainter(
          text: TextSpan(
            text: description.value,
            style: style,
            locale: ParkNameText.dataLocale,
          ),
          textDirection: TextDirection.ltr,
          textScaler: scaler,
          maxLines: shownLines,
        )..layout(maxWidth: constraints.maxWidth);
        final isLong = painter.didExceedMaxLines;
        painter.dispose();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              description.value,
              locale: ParkNameText.dataLocale,
              textDirection: TextDirection.ltr,
              textAlign: scaler.scale(10) > 10 * _raggedScale
                  ? TextAlign.start
                  : TextAlign.justify,
              style: style,
              maxLines: isOpen.value ? null : shownLines,
              overflow: isOpen.value ? null : TextOverflow.ellipsis,
            ),
            if (isLong)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Semantics(
                  button: true,
                  child: InkWell(
                    onTap: () => isOpen.value = !isOpen.value,
                    splashFactory: NoSplash.splashFactory,
                    borderRadius: BorderRadius.circular(8),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(
                        minHeight: 48,
                        minWidth: 48,
                      ),
                      // At the top of the target, close to the words it is
                      // about.
                      child: Align(
                        widthFactor: 1,
                        heightFactor: 1,
                        alignment: AlignmentDirectional.topStart,
                        child: Text(
                          isOpen.value ? l10n.parkReadLess : l10n.parkReadMore,
                          style: context.textTheme.titleSmall?.copyWith(
                            color: context.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              )
            else
              SizedBox(height: context.spacing.lg),
          ],
        );
      },
    );
  }
}

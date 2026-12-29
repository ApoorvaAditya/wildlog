import 'package:flutter/widgets.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'share_anchor.freezed.dart';

/// Where the share sheet points to on screen. iPads (and some desktops)
/// require it and crash without a usable one, so every share call takes
/// one, and it is always a finite, non-empty rectangle.
///
/// `copyWith` is disabled: it would let callers skip validation.
@Freezed(copyWith: false)
abstract class ShareAnchor with _$ShareAnchor {
  const new _();

  const factory _internal(Rect rect) = _ShareAnchor;

  /// A finite rectangle with positive width and height, else `null`.
  static ShareAnchor? fromRect(Rect rect) =>
      rect.isFinite && rect.width > 0 && rect.height > 0
      ? ShareAnchor._internal(rect)
      : null;

  /// The on-screen box of the widget [context] belongs to (typically the
  /// share button's own context). When that box is not laid out yet, falls
  /// back to a small rectangle at the centre of the screen, so there is
  /// always a valid anchor.
  // A static method, not a second factory: freezed would treat a second
  // factory as another union case.
  // ignore: prefer_constructors_over_static_methods
  static ShareAnchor of(BuildContext context) {
    final box = context.findRenderObject();
    if (box is RenderBox && box.hasSize && box.attached) {
      final anchor = fromRect(box.localToGlobal(Offset.zero) & box.size);
      if (anchor != null) return anchor;
    }
    final size = MediaQuery.sizeOf(context);
    return ShareAnchor._internal(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2),
        width: 1,
        height: 1,
      ),
    );
  }
}

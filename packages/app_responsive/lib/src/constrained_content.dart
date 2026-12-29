import 'package:flutter/widgets.dart';

/// Keeps content to a readable width and centres it, so lists and forms do
/// not stretch edge to edge on tablets and desktop windows. On narrow
/// windows it changes nothing.
///
/// [maxWidth] is at least 320 and finite, so the column can neither collapse
/// nor be disabled by accident.
class ConstrainedContent extends StatelessWidget {
  /// Creates the column; 720 logical pixels wide at most by default.
  const new({required this.child, this.maxWidth = defaultMaxWidth, super.key})
    : assert(
        maxWidth >= 320 && maxWidth < double.infinity,
        'maxWidth must be finite and at least 320',
      );

  /// A comfortable reading width.
  static const double defaultMaxWidth = 720;

  /// The widest the content may be.
  final double maxWidth;

  /// The content.
  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: child,
    ),
  );
}

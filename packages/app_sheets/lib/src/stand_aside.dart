import 'package:app_responsive/app_responsive.dart';
import 'package:flutter/widgets.dart';

/// Whether sheets stand at the side instead of coming up from the bottom: on
/// wide windows, and on a phone on its side, which has no height for them.
bool sheetsStandAside(BuildContext context) {
  final window = WindowClass.ofSize(MediaQuery.sizeOf(context));
  return switch ((window.width, window.height)) {
    (WindowWidthClass.compact, _) => false,
    (WindowWidthClass.medium, WindowHeightClass.compact) => true,
    (WindowWidthClass.medium, _) => false,
    (
      WindowWidthClass.expanded ||
          WindowWidthClass.large ||
          WindowWidthClass.extraLarge,
      _,
    ) =>
      true,
  };
}

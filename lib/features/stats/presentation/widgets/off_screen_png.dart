import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Draws [child] out of sight, [width] wide and as tall as it needs, and
/// answers it as PNG bytes; empty if it could not be encoded. The text size
/// of the device is left out, so the picture looks the same on every phone.
///
/// The widget lives in the overlay of [context] for one frame, left of the
/// screen: something has to be laid out and painted to be photographed.
Future<Uint8List> offScreenPng(
  BuildContext context, {
  required Widget child,
  required double width,
  required double pixelRatio,
}) async {
  final boundary = GlobalKey();
  final entry = OverlayEntry(
    builder: (context) => Positioned(
      left: -2 * width,
      top: 0,
      width: width,
      child: ExcludeSemantics(
        child: IgnorePointer(
          child: MediaQuery.withNoTextScaling(
            child: RepaintBoundary(
              key: boundary,
              child: Material(child: child),
            ),
          ),
        ),
      ),
    ),
  );
  Overlay.of(context, rootOverlay: true).insert(entry);
  try {
    await WidgetsBinding.instance.endOfFrame;
    final painted = boundary.currentContext?.findRenderObject();
    return painted is RenderRepaintBoundary
        ? await _encode(painted, pixelRatio)
        : Uint8List(0);
  } finally {
    entry
      ..remove()
      ..dispose();
  }
}

Future<Uint8List> _encode(
  RenderRepaintBoundary boundary,
  double pixelRatio,
) async {
  final image = await boundary.toImage(pixelRatio: pixelRatio);
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data?.buffer.asUint8List() ?? Uint8List(0);
  } finally {
    image.dispose();
  }
}

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:wildlog/theme/field_colors.dart';

/// The black of space behind the globe.
const Color globeSpace = FieldColors.space;

/// Shows `assets/globe/globe.html` and passes messages to and from it. From
/// Visado.
class GlobeFrame extends HookWidget {
  /// Creates the frame.
  const new({required this.messages, required this.onMessage, super.key});

  /// What to tell the page.
  final Stream<String> messages;

  /// Called with what the page says.
  final ValueChanged<String> onMessage;

  /// Whether this platform has a web view to show the globe in: Linux and
  /// Windows have none.
  static bool get canShow => const {
    TargetPlatform.android,
    TargetPlatform.iOS,
    TargetPlatform.macOS,
  }.contains(defaultTargetPlatform);

  @override
  Widget build(BuildContext context) {
    final listener = useRef(onMessage)..value = onMessage;
    final controller = useMemoized(() {
      final controller = WebViewController();
      unawaited(_open(controller, (text) => listener.value(text)));
      return controller;
    });
    useEffect(
      () => messages
          .listen(
            (text) => unawaited(
              controller.runJavaScript('receive(${jsonEncode(text)})'),
            ),
          )
          .cancel,
      [messages, controller],
    );
    // The globe turns under a finger instead of the page scrolling.
    return WebViewWidget(
      controller: controller,
      gestureRecognizers: const {
        Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
      },
    );
  }

  static Future<void> _open(
    WebViewController controller,
    ValueChanged<String> onMessage,
  ) async {
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await controller.setBackgroundColor(globeSpace);
    await controller.addJavaScriptChannel(
      'Host',
      onMessageReceived: (message) => onMessage(message.message),
    );
    await controller.loadFlutterAsset('assets/globe/globe.html');
  }
}

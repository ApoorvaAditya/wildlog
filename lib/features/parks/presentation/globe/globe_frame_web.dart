import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:ui_web' as ui_web;

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:material_ui/material_ui.dart';
import 'package:web/web.dart' as web;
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

  /// Whether this platform can show the globe: every browser can.
  static bool get canShow => true;

  @override
  Widget build(BuildContext context) {
    final listener = useRef(onMessage)..value = onMessage;
    final frame = useMemoized(
      () => web.HTMLIFrameElement()
        ..src = ui_web.assetManager.getAssetUrl('assets/globe/globe.html')
        // The list of parks says the same in words.
        ..ariaHidden = 'true'
        ..tabIndex = -1
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%',
    );
    useEffect(() {
      final handler = (web.MessageEvent event) {
        if (event.source == frame.contentWindow &&
            event.origin == web.window.location.origin) {
          if (event.data.dartify() case final String text) {
            listener.value(text);
          }
        }
      }.toJS;
      web.window.addEventListener('message', handler);
      return () => web.window.removeEventListener('message', handler);
    }, [frame]);
    useEffect(
      () => messages
          .listen(
            (text) => frame.contentWindow?.postMessage(
              text.toJS,
              web.window.location.origin.toJS,
            ),
          )
          .cancel,
      [messages, frame],
    );
    return HtmlElementView.fromTagName(
      tagName: 'div',
      onElementCreated: (element) {
        if (element case final JSObject host) {
          host.callMethod<JSAny?>('append'.toJS, frame);
        }
      },
    );
  }
}

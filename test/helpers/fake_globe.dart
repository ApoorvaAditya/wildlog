import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

/// Stands in for the web view with the globe, which tests cannot show. It
/// answers like `assets/globe/globe.js` and keeps what it was told. From
/// Visado.
class FakeGlobe extends WebViewPlatform {
  /// Replaces the web view of every widget from now on.
  factory install() {
    final globe = FakeGlobe._();
    WebViewPlatform.instance = globe;
    return current = globe;
  }

  new _();

  /// The one that is installed.
  static FakeGlobe current = FakeGlobe.install();

  /// Whether parks appear once it gets them.
  bool canDraw = true;

  /// Whether it says it is ready once it is loaded.
  bool canLoad = true;

  /// Everything it was told, oldest first.
  final List<Map<String, dynamic>> told = [];

  void Function(JavaScriptMessage message) _onMessage = (_) {};

  /// The last command of a [type].
  Map<String, dynamic> last(String type) =>
      told.lastWhere((command) => command['type'] == type);

  /// How many commands of a [type] there were.
  int count(String type) =>
      told.where((command) => command['type'] == type).length;

  /// Someone taps on the globe, with a finger that covers [reach] degrees.
  void tap(double lat, double lng, {double reach = 0.5}) =>
      say({'type': 'tap', 'lat': lat, 'lng': lng, 'reach': reach});

  /// The page says [message].
  void say(Object message) =>
      _onMessage(JavaScriptMessage(message: jsonEncode(message)));

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => _FakeController(this, params);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _FakeWidget(params);
}

class _FakeController extends PlatformWebViewController {
  new(this._globe, super.params) : super.implementation();

  final FakeGlobe _globe;

  static final RegExp _call = RegExp(r'^receive\((.*)\)$');

  @override
  Future<void> setJavaScriptMode(JavaScriptMode javaScriptMode) async {}

  @override
  Future<void> setBackgroundColor(Color color) async {}

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async =>
      _globe._onMessage = params.onMessageReceived;

  @override
  Future<void> loadFlutterAsset(String key) async {
    if (_globe.canLoad) _globe.say({'type': 'ready'});
  }

  @override
  Future<void> runJavaScript(String javaScript) async {
    final argument = _call.firstMatch(javaScript)?.group(1) ?? '""';
    if (jsonDecode(argument) case final String text) {
      if (jsonDecode(text) case final Map<String, dynamic> command) {
        _globe.told.add(command);
        if (command['type'] == 'parks' && _globe.canDraw) {
          _globe.say({'type': 'shown'});
        }
      }
    }
  }
}

class _FakeWidget extends PlatformWebViewWidget {
  new(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

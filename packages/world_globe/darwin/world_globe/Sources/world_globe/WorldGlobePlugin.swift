import Foundation

#if os(iOS)
  import Flutter
  import UIKit
#else
  import AppKit
  import FlutterMacOS
#endif

/// Offers `GlobeView` to Flutter.
public final class WorldGlobePlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    #if os(iOS)
      registrar.register(
        GlobeFactory(registrar.messenger()),
        withId: GlobeView.type,
        gestureRecognizersBlockingPolicy:
          FlutterPlatformViewGestureRecognizersBlockingPolicyWaitUntilTouchesEnded
      )
    #else
      registrar.register(GlobeFactory(registrar.messenger), withId: GlobeView.type)
    #endif
  }
}

/// Makes a globe when Flutter shows the widget.
private final class GlobeFactory: NSObject, FlutterPlatformViewFactory {
  private let messenger: FlutterBinaryMessenger

  init(_ messenger: FlutterBinaryMessenger) {
    self.messenger = messenger
  }

  #if os(iOS)
    func createArgsCodec() -> FlutterMessageCodec & NSObjectProtocol {
      FlutterStandardMessageCodec.sharedInstance()
    }

    func create(
      withFrame frame: CGRect, viewIdentifier id: Int64, arguments: Any?
    ) -> FlutterPlatformView {
      GlobeView(id: id, arguments: arguments, messenger: messenger)
    }
  #else
    func createArgsCodec() -> (FlutterMessageCodec & NSObjectProtocol)? {
      FlutterStandardMessageCodec.sharedInstance()
    }

    func create(withViewIdentifier id: Int64, arguments: Any?) -> NSView {
      GlobeView(id: id, arguments: arguments, messenger: messenger)
    }
  #endif
}

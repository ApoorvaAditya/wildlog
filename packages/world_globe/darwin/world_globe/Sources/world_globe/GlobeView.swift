import MapKit

#if os(iOS)
  import Flutter
  import UIKit

  typealias PlatformView = UIView
  typealias PlatformTap = UITapGestureRecognizer
#else
  import AppKit
  import FlutterMacOS

  typealias PlatformView = NSView
  typealias PlatformTap = NSClickGestureRecognizer
#endif

/// Apple's globe with coloured land, for one Flutter widget.
final class GlobeView: PlatformView {
  static let type = "world_globe"

  /// How far a finger reaches around a tap, in points.
  private static let fingerReach = 20.0

  private let map = MKMapView()
  private let channel: FlutterMethodChannel
  private let land: Land
  private let tiles = TileLog()
  private let closest: Double

  /// The camera to start with, until the view has a size.
  private var start: Move?
  private var covered: [Double] = [0, 0, 0, 0]

  /// Whether the camera may go as far as MapKit lets it. Otherwise it stops
  /// where the land would get blurred.
  private var isUnlimited = false

  /// Whether the camera is flying to a place.
  private var isOnItsWay = false

  /// How many times larger than this view the map is.
  private var enlargement = 1.0

  private var shown: LandOverlay?
  private var waiting: Look?
  private var isPreparing = false

  init(id: Int64, arguments: Any?, messenger: FlutterBinaryMessenger) {
    let arguments = arguments as? [String: Any] ?? [:]
    channel = FlutterMethodChannel(name: "\(Self.type)/\(id)", binaryMessenger: messenger)
    land = Land(arguments)
    closest = arguments["closest"] as? Double ?? 0
    start = Move(arguments["camera"])
    super.init(frame: .zero)

    let configuration = MKHybridMapConfiguration(elevationStyle: .realistic)
    configuration.pointOfInterestFilter = .excludingAll
    map.preferredConfiguration = configuration
    map.isPitchEnabled = false
    map.isRotateEnabled = false
    map.showsCompass = false
    map.delegate = self
    addSubview(map)
    listenForTaps()

    cover(arguments["covered"])
    show(LandOverlay(land: land, look: Look(arguments), tiles: tiles))
    channel.setMethodCallHandler { [weak self] call, result in
      self?.receive(call)
      result(nil)
    }
  }

  @available(*, unavailable)
  required init?(coder: NSCoder) {
    nil
  }

  private func receive(_ call: FlutterMethodCall) {
    switch call.method {
    case "paint": paint(Look(call.arguments as? [String: Any] ?? [:]))
    case "cover": cover(call.arguments)
    case "move": if let move = Move(call.arguments) { self.move(move) }
    case "zoom": zoom(call.arguments)
    default: break
    }
  }

  // MARK: - Colours

  private func paint(_ look: Look) {
    waiting = look
    paintWaiting()
  }

  /// One look at a time; of those that come in between only the last counts.
  private func paintWaiting() {
    guard !isPreparing, let look = waiting else { return }
    waiting = nil
    guard look != shown?.look else { return }
    isPreparing = true
    let overlay = LandOverlay(land: land, look: look, tiles: tiles)
    let inSight = tiles.around(MKMapPoint(map.camera.centerCoordinate), level: level)
    let scale = pixelsPerPoint
    DispatchQueue.global(qos: .userInteractive).async {
      overlay.prepare(inSight, scale: scale)
      DispatchQueue.main.async { [weak self] in
        self?.show(overlay)
        self?.isPreparing = false
        self?.paintWaiting()
      }
    }
  }

  private func show(_ overlay: LandOverlay) {
    map.addOverlay(overlay, level: .aboveRoads)
    if let shown { map.removeOverlay(shown) }
    shown = overlay
  }

  private var pixelsPerPoint: Double {
    #if os(iOS)
      Double(traitCollection.displayScale)
    #else
      Double(window?.backingScaleFactor ?? 2)
    #endif
  }

  // MARK: - Camera

  private func move(_ move: Move) {
    guard map.bounds.height > 0 else {
      start = move
      return
    }
    let limit = Self.sharpDistance(at: move.center.latitude, height: bounds.height)
    let farthest = distanceToEdge(at: move.center.latitude)
    let needed = min(distanceToSee(degrees: move.span), farthest)
    isUnlimited = needed > limit
    #if os(iOS)
      // On macOS a point has two pixels, for which coarse tiles are enough.
      if isUnlimited {
        enlarge(to: Self.enlarged)
      } else if map.camera.centerCoordinateDistance * Self.enlarged < limit {
        enlarge(to: 1)
      }
    #endif
    // The way may start or lead where another limit holds, so there is none until
    // the camera is there.
    map.cameraZoomRange = MKMapView.CameraZoomRange(minCenterCoordinateDistance: closest)
    isOnItsWay = move.isAnimated
    let distance = min(max(min(move.distance, limit), needed), farthest)
    map.setCamera(
      Self.camera(over: move.center, distance: distance), animated: move.isAnimated)
    if !move.isAnimated { limitZoom() }
  }

  private func zoom(_ arguments: Any?) {
    guard let arguments = arguments as? [String: Any], let times = arguments["times"] as? Double
    else { return }
    let camera = map.camera
    let farthest =
      isUnlimited
      ? Double.greatestFiniteMagnitude
      : Self.sharpDistance(at: camera.centerCoordinate.latitude, height: bounds.height)
    let distance = max(closest, min(camera.centerCoordinateDistance / times, farthest))
    map.setCamera(
      Self.camera(over: camera.centerCoordinate, distance: distance),
      animated: arguments["animated"] as? Bool ?? false)
  }

  /// Straight above `center`, with north at the top.
  private static func camera(over center: CLLocationCoordinate2D, distance: Double) -> MKMapCamera {
    MKMapCamera(lookingAtCenter: center, fromDistance: distance, pitch: 0, heading: 0)
  }

  /// Keeps fingers from zooming out to where MapKit's tiles get blurred.
  private func limitZoom() {
    guard !isUnlimited, !isOnItsWay, bounds.height > 0 else { return }
    let limit = Self.sharpDistance(
      at: map.camera.centerCoordinate.latitude, height: bounds.height)
    // Each change stops the map for a moment.
    guard abs(map.cameraZoomRange.maxCenterCoordinateDistance / limit - 1) > 0.005 else { return }
    map.cameraZoomRange = MKMapView.CameraZoomRange(
      minCenterCoordinateDistance: min(closest, limit), maxCenterCoordinateDistance: limit)
  }

  /// How far away the camera must be for a place that is `degrees` wide, with a
  /// little space around it. On a globe its edges bend away.
  private func distanceToSee(degrees: Double) -> Double {
    let free = min(
      bounds.width - covered[0] - covered[2], bounds.height - covered[1] - covered[3])
    guard degrees > 0, free > 0 else { return 0 }
    let earth = 6_371_000.0
    let edge = min(degrees, 180) / 2 * .pi / 180
    let across = 2 * earth * sin(edge) * 1.1
    return across * bounds.height / (free * Self.viewAngle) - earth * (1 - cos(edge))
  }

  /// The farthest distance MapKit accepts so close to a pole. Its flat map ends
  /// there, and may not end within the view, not even where something covers it.
  /// Asked for more, MapKit goes elsewhere: from Antarctica to South Africa.
  private func distanceToEdge(at latitude: Double) -> Double {
    let center = (covered[1] + bounds.height - covered[3]) / 2
    let room = latitude < 0 ? bounds.height - center : center
    let pole = 0.5 - log(tan(.pi / 4 + abs(latitude) * .pi / 360)) / (2 * .pi)
    return Self.worldWidth(at: latitude, distance: 1, height: bounds.height) * pole / room
  }

  /// How wide the world would be on a flat map of the same scale, in points.
  private static func worldWidth(at latitude: Double, distance: Double, height: Double) -> Double {
    let metres = MKMapSize.world.width * MKMetersPerMapPointAtLatitude(latitude)
    return metres * height / (distance * viewAngle)
  }

  /// The farthest distance with sharp land. Tiles have 512 pixels, and from
  /// here on MapKit spreads one over more than 256 points, up to 512.
  private static func sharpDistance(at latitude: Double, height: Double) -> Double {
    // A hair closer, so that rounding does not decide.
    worldWidth(at: latitude, distance: 1, height: height) / 2048 * 0.985
  }

  /// MapKit's camera sees 30 degrees from top to bottom.
  private static let viewAngle = 2 * tan(15 * Double.pi / 180)

  /// The level of the tiles in sight.
  private var level: Int {
    let camera = map.camera
    guard camera.centerCoordinateDistance > 0, map.bounds.height > 0 else { return 0 }
    let width = Self.worldWidth(
      at: camera.centerCoordinate.latitude,
      distance: camera.centerCoordinateDistance,
      height: map.bounds.height)
    return Int(log2(width / 256))
  }

  // MARK: - Layout

  private func cover(_ insets: Any?) {
    covered = insets as? [Double] ?? covered
    setNeedsMapLayout()
  }

  /// MapKit picks its tiles by the size of the view. A view larger than the
  /// screen, shown smaller, gets finer ones. With this much, tiles are sharp
  /// even where MapKit's camera stops. Labels shrink too, so this is only for
  /// places that do not fit otherwise.
  private static let enlarged = 1.3

  private func enlarge(to factor: Double) {
    guard factor != enlargement else { return }
    // MapKit keeps the scale when its view grows, and so gets farther away. It
    // draws that at once, so this must be made up for before.
    let camera = map.camera
    map.cameraZoomRange = MKMapView.CameraZoomRange(minCenterCoordinateDistance: closest)
    map.camera = Self.camera(
      over: camera.centerCoordinate,
      distance: camera.centerCoordinateDistance * enlargement / factor)
    enlargement = factor
    layoutMap()
  }

  private func layoutMap() {
    guard bounds.height > 0 else { return }
    #if os(iOS)
      let size = CGSize(width: bounds.width * enlargement, height: bounds.height * enlargement)
      if map.bounds.size != size {
        map.transform = .identity
        map.frame = CGRect(origin: .zero, size: size)
        map.transform = CGAffineTransform(scaleX: 1 / enlargement, y: 1 / enlargement)
        map.center = CGPoint(x: bounds.midX, y: bounds.midY)
      }
      map.insetsLayoutMarginsFromSafeArea = false
      map.layoutMargins = UIEdgeInsets(
        top: covered[1] * enlargement, left: covered[0] * enlargement,
        bottom: covered[3] * enlargement, right: covered[2] * enlargement)
    #else
      map.frame = bounds
    #endif
    if let start {
      self.start = nil
      move(start)
    }
  }

  #if os(iOS)
    private func setNeedsMapLayout() {
      setNeedsLayout()
    }

    override func layoutSubviews() {
      super.layoutSubviews()
      layoutMap()
      limitZoom()
    }
  #else
    private func setNeedsMapLayout() {
      needsLayout = true
    }

    override func layout() {
      super.layout()
      layoutMap()
      limitZoom()
    }
  #endif

  // MARK: - Taps

  private func listenForTaps() {
    let twice = PlatformTap(target: nil, action: nil)
    let once = PlatformTap(target: self, action: #selector(onTap))
    #if os(iOS)
      twice.numberOfTapsRequired = 2
      once.require(toFail: twice)
    #else
      twice.numberOfClicksRequired = 2
      twice.delegate = self
      once.delegate = self
    #endif
    map.addGestureRecognizer(twice)
    map.addGestureRecognizer(once)
  }

  @objc private func onTap(_ tap: PlatformTap) {
    let place = map.convert(tap.location(in: map), toCoordinateFrom: map)
    guard CLLocationCoordinate2DIsValid(place) else { return }
    let metresPerPoint = map.camera.centerCoordinateDistance * Self.viewAngle / bounds.height
    channel.invokeMethod(
      "tap",
      arguments: [
        "lat": place.latitude,
        "lng": place.longitude,
        "reach": Self.fingerReach * metresPerPoint / 111_000,
      ])
  }

  /// Where the camera should go.
  private struct Move {
    let center: CLLocationCoordinate2D
    let distance: Double

    /// How many degrees must be in sight.
    let span: Double
    let isAnimated: Bool

    init?(_ arguments: Any?) {
      guard let arguments = arguments as? [String: Any],
        let latitude = arguments["lat"] as? Double,
        let longitude = arguments["lng"] as? Double,
        let distance = arguments["distance"] as? Double,
        let span = arguments["span"] as? Double
      else { return nil }
      center = CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
      self.distance = distance
      self.span = span
      isAnimated = arguments["animated"] as? Bool ?? false
    }
  }
}

extension GlobeView: MKMapViewDelegate {
  func mapView(_ mapView: MKMapView, rendererFor overlay: MKOverlay) -> MKOverlayRenderer {
    LandRenderer(overlay: overlay)
  }

  func mapView(_ mapView: MKMapView, regionDidChangeAnimated animated: Bool) {
    isOnItsWay = false
    limitZoom()
  }
}

#if os(iOS)
  extension GlobeView: FlutterPlatformView {
    func view() -> UIView {
      self
    }
  }
#else
  extension GlobeView: NSGestureRecognizerDelegate {
    func gestureRecognizer(
      _ recognizer: NSGestureRecognizer,
      shouldRecognizeSimultaneouslyWith other: NSGestureRecognizer
    ) -> Bool {
      true
    }

    func gestureRecognizer(
      _ recognizer: NSGestureRecognizer, shouldRequireFailureOf other: NSGestureRecognizer
    ) -> Bool {
      (recognizer as? NSClickGestureRecognizer)?.numberOfClicksRequired == 1
        && (other as? NSClickGestureRecognizer)?.numberOfClicksRequired == 2
    }
  }
#endif

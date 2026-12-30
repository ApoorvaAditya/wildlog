import CoreGraphics
import MapKit

/// All land in one overlay, with one look.
///
/// MapKit paints overlays into the tiles of the globe, tile by tile, and shows
/// each tile when it is done. So colours appear together only if every tile is
/// done at once. That is why the tiles in sight are painted first (`prepare`),
/// off the main thread, and the overlay is shown after that: MapKit then only
/// copies pictures.
final class LandOverlay: NSObject, MKOverlay, @unchecked Sendable {
  let coordinate = CLLocationCoordinate2D(latitude: 0, longitude: 0)
  let boundingMapRect = MKMapRect.world
  let look: Look

  private let land: Land
  private let tiles: TileLog
  private let lock = NSLock()
  private var pictures: [Tile: CGImage] = [:]

  init(land: Land, look: Look, tiles: TileLog) {
    self.land = land
    self.look = look
    self.tiles = tiles
  }

  /// Paints `wanted` on all cores.
  func prepare(_ wanted: [Tile], scale: Double) {
    DispatchQueue.concurrentPerform(iterations: wanted.count) { index in
      let tile = wanted[index]
      let picture = paint(tile, scale: scale)
      lock.withLock { pictures[tile] = picture }
    }
  }

  /// MapKit wants `tile`, on one of its threads.
  func draw(_ tile: Tile, scale: Double, in context: CGContext) {
    tiles.add(tile)
    // MapKit keeps what it got, so the picture is not needed again.
    guard let picture = lock.withLock({ pictures.removeValue(forKey: tile) }) else {
      look.draw(land, area: tile.area, pointSize: scale / tile.zoom, in: context)
      return
    }
    context.saveGState()
    context.interpolationQuality = .none
    // Pictures start at the bottom, the map at the top.
    context.translateBy(x: tile.area.minX, y: tile.area.maxY)
    context.scaleBy(x: 1, y: -1)
    context.draw(picture, in: CGRect(origin: .zero, size: tile.area.size))
    context.restoreGState()
  }

  private func paint(_ tile: Tile, scale: Double) -> CGImage? {
    let context = CGContext(
      data: nil,
      width: Int((tile.area.width * tile.zoom).rounded()),
      height: Int((tile.area.height * tile.zoom).rounded()),
      bitsPerComponent: 8,
      bytesPerRow: 0,
      space: CGColorSpace(name: CGColorSpace.sRGB) ?? CGColorSpaceCreateDeviceRGB(),
      bitmapInfo: CGImageAlphaInfo.premultipliedFirst.rawValue
        | CGBitmapInfo.byteOrder32Little.rawValue
    )
    guard let context else { return nil }
    context.scaleBy(x: tile.zoom, y: -tile.zoom)
    context.translateBy(x: -tile.area.minX, y: -tile.area.maxY)
    look.draw(land, area: tile.area, pointSize: scale / tile.zoom, in: context)
    return context.makeImage()
  }
}

/// Hands MapKit's requests to the overlay.
final class LandRenderer: MKOverlayRenderer {
  override func draw(_ mapRect: MKMapRect, zoomScale: MKZoomScale, in context: CGContext) {
    // The overlay starts where the world does, so map points are the points of
    // this context too.
    (overlay as? LandOverlay)?.draw(
      Tile(
        area: CGRect(
          x: mapRect.minX, y: mapRect.minY, width: mapRect.width, height: mapRect.height),
        zoom: Double(zoomScale)),
      scale: Double(contentScaleFactor),
      in: context)
  }
}

/// A part of the map that MapKit paints as one picture.
struct Tile: Hashable, Sendable {
  /// In map points.
  let area: CGRect

  /// Pixels per map point.
  let zoom: Double

  /// How many times the world was halved to get tiles of this size.
  var level: Int { Int(log2(MKMapSize.world.width / area.width).rounded()) }
}

/// Every tile MapKit has asked for. MapKit does not say which tiles it shows,
/// but it asks for the same ones again.
final class TileLog: @unchecked Sendable {
  /// More than are in sight at any zoom, and still at most 64 MB of pictures.
  private static let most = 64

  private let lock = NSLock()
  private var tiles: Set<Tile> = []

  func add(_ tile: Tile) {
    _ = lock.withLock { tiles.insert(tile) }
  }

  /// The tiles of `level` that are closest to `center`.
  func around(_ center: MKMapPoint, level: Int) -> [Tile] {
    let world = MKMapSize.world.width
    func distance(_ tile: Tile) -> Double {
      let across = abs(tile.area.midX - center.x)
      return hypot(min(across, world - across), tile.area.midY - center.y)
    }
    let candidates = lock.withLock { tiles.filter { $0.level == level } }
    return Array(candidates.sorted { distance($0) < distance($1) }.prefix(Self.most))
  }
}

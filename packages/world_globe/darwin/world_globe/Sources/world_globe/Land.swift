import CoreGraphics
import MapKit

/// The land and the dots, in the order they are drawn. Never changes, so all
/// threads may read it.
final class Land: Sendable {
  /// One polygon or one dot. Its path is a copy that nobody can change.
  struct Piece: @unchecked Sendable {
    /// In map points.
    let path: CGPath
    let box: CGRect

    /// Which look it has.
    let item: Int
  }

  let pieces: [Piece]

  init(_ arguments: [String: Any]) {
    let points = numbers(arguments["points"], as: Double.self)
    let rings = numbers(arguments["rings"], as: Int32.self)
    let polygons = numbers(arguments["polygons"], as: Int32.self)
    let shapes = numbers(arguments["shapes"], as: Int32.self)
    let dots = numbers(arguments["dots"], as: Double.self)
    let radius = arguments["dotRadius"] as? Double ?? 0

    var point = 0
    var ring = 0
    var polygon = 0
    var land: [Piece] = []
    for (item, polygonCount) in shapes.enumerated() {
      for _ in 0..<polygonCount {
        let path = CGMutablePath()
        for _ in 0..<polygons[polygon] {
          let count = Int(rings[ring])
          path.addLines(
            between: (point..<point + count).map {
              place(points[2 * $0], points[2 * $0 + 1])
            })
          path.closeSubpath()
          point += count
          ring += 1
        }
        polygon += 1
        land.append(Piece(path: path.copy() ?? path, box: path.boundingBox, item: item))
      }
    }
    // A small country inside a big one must stay visible.
    land.sort { $0.box.width * $0.box.height > $1.box.width * $1.box.height }

    let circles = (0..<dots.count / 2).map { dot in
      let center = place(dots[2 * dot], dots[2 * dot + 1])
      let reach = radius * MKMapPointsPerMeterAtLatitude(dots[2 * dot])
      let box = CGRect(origin: center, size: .zero).insetBy(dx: -reach, dy: -reach)
      return Piece(path: CGPath(ellipseIn: box, transform: nil), box: box, item: shapes.count + dot)
    }
    pieces = land + circles
  }
}

/// How each piece looks at one moment.
struct Look: Equatable, Sendable {
  private let fills: [Ink]
  private let borders: [Ink]
  private let widths: [Double]
  private let onTop: Set<Int32>

  init(_ arguments: [String: Any]) {
    fills = numbers(arguments["fills"], as: Int32.self).map(Ink.init)
    borders = numbers(arguments["borders"], as: Int32.self).map(Ink.init)
    widths = numbers(arguments["widths"], as: Double.self)
    onTop = Set(numbers(arguments["onTop"], as: Int32.self))
  }

  /// Draws `land` into a context that measures in map points, of which
  /// `pointSize` make one point on the screen. Only `area` is needed.
  func draw(_ land: Land, area: CGRect, pointSize: Double, in context: CGContext) {
    let reach = -(widths.max() ?? 0) * pointSize
    let touched = land.pieces.filter {
      $0.box.insetBy(dx: reach, dy: reach).intersects(area)
    }
    let isOnTop = { (piece: Land.Piece) in onTop.contains(Int32(piece.item)) }
    for piece in touched.filter({ !isOnTop($0) }) + touched.filter(isOnTop) {
      let spot = piece.box.insetBy(dx: reach, dy: reach).intersection(area)
      context.saveGState()
      context.addPath(piece.path)
      // Even-odd leaves the holes free.
      context.clip(using: .evenOdd)
      fills[piece.item].cover(spot, in: context)
      context.restoreGState()

      context.saveGState()
      context.addPath(piece.path)
      context.setLineJoin(.round)
      context.setLineCap(.round)
      context.setLineWidth(widths[piece.item] * pointSize)
      context.replacePathWithStrokedPath()
      context.clip()
      borders[piece.item].cover(spot, in: context)
      context.restoreGState()
    }
  }
}

/// One colour, as a picture of one pixel.
///
/// Core Graphics mixes up colours when several threads fill or stroke with more
/// than a few of them at once: parts of an edge get the colour of another
/// shape. Pictures are not affected. `tool/check_painting.sh` checks this.
struct Ink: Equatable, @unchecked Sendable {
  private let argb: Int32

  /// Never changes, so all threads may read it.
  private let picture: CGImage?

  init(_ argb: Int32) {
    self.argb = argb
    let bits = UInt32(bitPattern: argb)
    let alpha = bits >> 24
    let part = { (shift: UInt32) in UInt8(((bits >> shift & 0xFF) * alpha + 127) / 255) }
    let pixel = Data([part(16), part(8), part(0), UInt8(alpha)])
    picture = CGDataProvider(data: pixel as CFData).flatMap {
      CGImage(
        width: 1,
        height: 1,
        bitsPerComponent: 8,
        bitsPerPixel: 32,
        bytesPerRow: 4,
        space: CGColorSpace(name: CGColorSpace.sRGB) ?? CGColorSpaceCreateDeviceRGB(),
        bitmapInfo: CGBitmapInfo(rawValue: CGImageAlphaInfo.premultipliedLast.rawValue),
        provider: $0,
        decode: nil,
        shouldInterpolate: false,
        intent: .defaultIntent)
    }
  }

  static func == (one: Ink, other: Ink) -> Bool {
    one.argb == other.argb
  }

  func cover(_ area: CGRect, in context: CGContext) {
    guard let picture else { return }
    context.draw(picture, in: area)
  }
}

private func place(_ latitude: Double, _ longitude: Double) -> CGPoint {
  let point = MKMapPoint(CLLocationCoordinate2D(latitude: latitude, longitude: longitude))
  return CGPoint(x: point.x, y: point.y)
}

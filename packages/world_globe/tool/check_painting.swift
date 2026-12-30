// Paints the world's tiles one after another and on all cores at once, and
// compares every pixel. See check_painting.sh.

import Foundation
import MapKit

/// Stands in for the one that reads Flutter's lists.
func numbers<Number>(_ value: Any?, as _: Number.Type) -> [Number] {
  value as? [Number] ?? []
}

/// The app's outlines: whole hundredths of a degree, each point relative to the
/// one before.
func outlines(_ path: String) throws -> (land: Land, count: Int) {
  let data = try Data(contentsOf: URL(fileURLWithPath: path))
  let world = try JSONSerialization.jsonObject(with: data) as? [String: Any]
  var points: [Double] = []
  var rings: [Int32] = []
  var polygons: [Int32] = []
  var shapes: [Int32] = []
  for shape in world?["shapes"] as? [[String: Any]] ?? [] {
    let parts = shape["polygons"] as? [[[Int]]] ?? []
    shapes.append(Int32(parts.count))
    for part in parts {
      polygons.append(Int32(part.count))
      for ring in part {
        rings.append(Int32(ring.count / 2))
        var (longitude, latitude) = (0, 0)
        for index in stride(from: 0, to: ring.count, by: 2) {
          longitude += ring[index]
          latitude += ring[index + 1]
          points += [Double(latitude) / 100, Double(longitude) / 100]
        }
      }
    }
  }
  let land = Land([
    "points": points, "rings": rings, "polygons": polygons, "shapes": shapes,
    "dots": [12.52, -69.97, 1.35, 103.82], "dotRadius": 24000.0,
  ])
  return (land, shapes.count + 2)
}

/// Other colours each round, more than Core Graphics can keep apart.
func look(round: Int, count: Int) -> Look {
  let colors: [UInt32] = [0x34C759, 0xFFCC00, 0xFF9500, 0xFF3B30, 0xAF52DE, 0x5AC8FA, 0xE5E5EA]
  let color = { (item: Int) in colors[(item * 5 + round) % colors.count] }
  return Look([
    "fills": (0..<count).map { Int32(bitPattern: 0xB300_0000 | color($0)) },
    "borders": (0..<count).map { Int32(bitPattern: 0x9900_0000 | color($0)) },
    "widths": [Double](repeating: 0.8, count: count),
    "onTop": [Int32(round)],
  ])
}

/// What MapKit would show for `tile`.
func pixels(of tile: Tile, _ overlay: LandOverlay) -> [UInt32] {
  let side = 512
  var pixels = [UInt32](repeating: 0, count: side * side)
  pixels.withUnsafeMutableBytes { memory in
    let context = CGContext(
      data: memory.baseAddress, width: side, height: side, bitsPerComponent: 8,
      bytesPerRow: 4 * side, space: CGColorSpaceCreateDeviceRGB(),
      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)
    context?.scaleBy(x: tile.zoom, y: -tile.zoom)
    context?.translateBy(x: -tile.area.minX, y: -tile.area.maxY)
    if let context { overlay.draw(tile, scale: 3, in: context) }
  }
  return pixels
}

/// How many pixels are clearly another colour.
func wrong(_ some: [UInt32], _ others: [UInt32]) -> Int {
  zip(some, others).count { one, other in
    [0, 8, 16, 24].contains { abs(Int(one >> $0 & 0xFF) - Int(other >> $0 & 0xFF)) > 8 }
  }
}

let (land, count) = try outlines(CommandLine.arguments[1])
let side = MKMapSize.world.width / 8
let tiles = (0..<64).map {
  Tile(
    area: CGRect(x: Double($0 % 8) * side, y: Double($0 / 8) * side, width: side, height: side),
    zoom: 512 / side)
}
var broken = 0
var painted = 0
for round in 0..<20 {
  let look = look(round: round, count: count)
  let direct = LandOverlay(land: land, look: look, tiles: TileLog())
  let expected = tiles.map { pixels(of: $0, direct) }
  painted += expected.count { $0.contains { $0 != 0 } }

  let prepared = LandOverlay(land: land, look: look, tiles: TileLog())
  prepared.prepare(tiles, scale: 3)
  broken += tiles.indices.count { wrong(expected[$0], pixels(of: tiles[$0], prepared)) > 0 }

  let lock = NSLock()
  DispatchQueue.concurrentPerform(iterations: tiles.count) { index in
    let isWrong = wrong(expected[index], pixels(of: tiles[index], direct)) > 0
    if isWrong { lock.withLock { broken += 1 } }
  }
}
print("\(painted) tiles with land, \(broken) of \(2 * 20 * tiles.count) pictures wrong")
exit(broken == 0 && painted > 0 ? 0 : 1)

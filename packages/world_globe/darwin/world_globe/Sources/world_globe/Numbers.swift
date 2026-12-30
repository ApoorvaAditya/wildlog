import Foundation

#if os(iOS)
  import Flutter
#else
  import FlutterMacOS
#endif

/// The values of a typed list from Dart.
func numbers<Number>(_ value: Any?, as _: Number.Type) -> [Number] {
  guard let data = (value as? FlutterStandardTypedData)?.data else { return [] }
  return [Number](unsafeUninitializedCapacity: data.count / MemoryLayout<Number>.stride) {
    buffer, count in
    count = data.copyBytes(to: buffer) / MemoryLayout<Number>.stride
  }
}

// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "world_globe",
  platforms: [.iOS("17.0"), .macOS("14.0")],
  products: [
    .library(name: "world-globe", targets: ["world_globe"])
  ],
  dependencies: [
    .package(name: "FlutterFramework", path: "../FlutterFramework")
  ],
  targets: [
    .target(
      name: "world_globe",
      dependencies: [
        .product(name: "FlutterFramework", package: "FlutterFramework")
      ],
      // Flutter's own types are not made for the checks of Swift 6 yet.
      swiftSettings: [.swiftLanguageMode(.v5)]
    )
  ]
)

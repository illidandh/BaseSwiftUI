// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Domain",
  defaultLocalization: "en",
  platforms: [
    .iOS(.v17),
  ],
  products: [
    .library(
      name: "Domain",
      targets: ["Domain"]
    )
  ],
  dependencies: [
    .package(name: "Network", path: "../Network"),
  ],
  targets: [
    .target(
      name: "Domain",
      dependencies: [
        .product(name: "Network", package: "Network"),
      ],
      swiftSettings: [
        .swiftLanguageMode(.v6)
      ]
    ),
    .testTarget(
      name: "DomainTests",
      dependencies: ["Domain"]
    ),
  ]
)

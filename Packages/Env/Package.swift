// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Env",
  defaultLocalization: "en",
  platforms: [
    .iOS(.v17),
  ],
  products: [
    .library(
      name: "Env",
      targets: ["Env"]
    )
  ],
  dependencies: [
    .package(name: "Domain", path: "../Domain"),
    .package(name: "Network", path: "../Network"),
    .package(url: "https://github.com/evgenyneu/keychain-swift", branch: "master"),
  ],
  targets: [
    .target(
      name: "Env",
      dependencies: [
        .product(name: "Domain", package: "Domain"),
        .product(name: "Network", package: "Network"),
        .product(name: "KeychainSwift", package: "keychain-swift"),
      ],
      swiftSettings: [
        .swiftLanguageMode(.v6)
      ]
    ),
    .testTarget(
      name: "EnvTests",
      dependencies: ["Env"]
    ),
  ]
)

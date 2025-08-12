// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "Home",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "Home",
            targets: ["Home"]),
    ],
    dependencies: [
      .package(name: "Network", path: "../Network"),
      .package(name: "Env", path: "../Env"),
      .package(name: "Domain", path: "../Domain"),
      .package(name: "CommonUI", path: "../CommonUI"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "Home",
            dependencies: [
              .product(name: "Network", package: "Network"),
              .product(name: "Env", package: "Env"),
              .product(name: "Domain", package: "Domain"),
              .product(name: "CommonUI", package: "CommonUI"),
            ],
            swiftSettings: [
                .swiftLanguageMode(.v6)
            ]
        ),

    ]
)

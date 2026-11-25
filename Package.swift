// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ShanghaiRummyEngine",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "ShanghaiRummyEngine",
            targets: ["ShanghaiRummyEngine"]
        ),
    ],
    dependencies: [
        .package(path: "../PlayingCards/")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "ShanghaiRummyEngine",
            dependencies: [
                .product(name: "PlayingCards", package: "PlayingCards")
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
        .testTarget(
            name: "ShanghaiRummyEngineTests",
            dependencies: ["ShanghaiRummyEngine"],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)

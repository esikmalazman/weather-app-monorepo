// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "DSCuacaKit",
    platforms: [.iOS(.v27)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "DSCuacaKit",
            targets: ["DSCuacaKit"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "DSCuacaKit",
            resources: [
                .copy("Resources/AlloVariable.ttf"),
                .copy("Resources/Allo-OFL.txt"),
                .process("Resources/Assets.xcassets"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),

    ]
)

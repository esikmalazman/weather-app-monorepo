// swift-tools-version: 6.4
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "WeatherHome",
    platforms: [.iOS(.v27)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "WeatherHome",
            targets: ["WeatherHome"]
        ),
    ],
    dependencies: [
        .package(path: "../../Foundation/DSCuacaKit"),
        .package(path: "../../Foundation/Networking"),
        .package(path: "../../Foundation/Location"),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "WeatherHome",
            dependencies: [
                .product(name: "DSCuacaKit", package: "DSCuacaKit"),
                .product(name: "Networking", package: "Networking"),
                .product(name: "Location", package: "Location"),
            ],
            swiftSettings: [
                .enableUpcomingFeature("ApproachableConcurrency"),
            ],
        ),
    ]
)

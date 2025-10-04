// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AnimatedSwiftApp",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "AnimatedSwiftApp",
            targets: ["AnimatedSwiftApp"]),
    ],
    dependencies: [
        // Only include cross-platform dependencies
        .package(url: "https://github.com/apple/swift-argument-parser.git", from: "1.2.0"),
        .package(url: "https://github.com/apple/swift-collections.git", from: "1.0.0")
    ],
    targets: [
        .executableTarget(
            name: "AnimatedSwiftApp",
            dependencies: [
                .product(name: "ArgumentParser", package: "swift-argument-parser"),
                .product(name: "Collections", package: "swift-collections")
            ]),
        .testTarget(
            name: "AnimatedSwiftAppTests",
            dependencies: ["AnimatedSwiftApp"]),
    ]
)

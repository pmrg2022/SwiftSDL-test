// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "SwiftSDL",

    platforms: [
        .iOS(.v13),
        .tvOS(.v13),
        .macOS(.v10_15)
    ],

    products: [
        .library(
            name: "SwiftSDL",
            targets: ["SwiftSDL"]
        )
    ],

    dependencies: [
        .package(
            url: "https://github.com/apple/swift-argument-parser",
            from: "1.3.0"
        )
    ],

    targets: [

        // SDL3 binary framework

        .binaryTarget(
            name: "SDL3",
            path: "Dependencies/SDL3.xcframework"
        ),

        // C bridge

        .target(
            name: "CSDL",
            dependencies: ["SDL3"],
            path: "Dependencies/CSDL",
            cSettings: [
                .headerSearchPath(
                    "Sources/SDL3.xcframework/ios-arm64/Headers",
                    .when(platforms: [.iOS])
                )
            ]
        ),

        // Swift wrapper

        .target(
            name: "SwiftSDL",
            dependencies: [
                "CSDL",
                .product(
                    name: "ArgumentParser",
                    package: "swift-argument-parser"
                )
            ]
        )
    ]
)

// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "VdIdCore",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "VdIdCore", targets: ["VdIdCore"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/innovatrics/dot-ios-sdk-spm.git",
            exact: "8.10.0"
        )
    ],
    targets: [
        .target(
            name: "VdIdCore",
            dependencies: [
                .product(name: "DotDocument", package: "dot-ios-sdk-spm"),
                .product(name: "DotFaceLite", package: "dot-ios-sdk-spm")
            ]),
        .testTarget(
            name: "VdIdCoreTest",
            dependencies: ["VdIdDocument"])
    ]
)

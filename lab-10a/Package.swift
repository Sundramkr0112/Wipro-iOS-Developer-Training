// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Lab10A",
    products: [
        .library(name: "Lab10ACore", targets: ["Lab10ACore"])
    ],
    targets: [
        .target(name: "Lab10ACore"),
        .testTarget(
            name: "Lab10ACoreTests",
            dependencies: ["Lab10ACore"]
        )
    ]
)

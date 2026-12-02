// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CampusCompanion",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CampusCompanionCore",
            targets: ["CampusCompanionCore"]
        )
    ],
    targets: [
        .target(name: "CampusCompanionCore"),
        .testTarget(
            name: "CampusCompanionCoreTests",
            dependencies: ["CampusCompanionCore"]
        )
    ]
)

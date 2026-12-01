// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorAppTrackingTransparency",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorAppTrackingTransparency",
            targets: ["AppTrackingTransparencyPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "AppTrackingTransparencyPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/AppTrackingTransparencyPlugin"),
        .testTarget(
            name: "AppTrackingTransparencyPluginTests",
            dependencies: ["AppTrackingTransparencyPlugin"],
            path: "ios/Tests/AppTrackingTransparencyPluginTests")
    ]
)

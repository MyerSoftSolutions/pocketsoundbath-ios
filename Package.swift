// swift-tools-version:5.9
// Pocket Sound Bath SDK 0.1.0-rc.2. Written by the SDK's release script: do not edit by hand.
import PackageDescription

let package = Package(
    name: "PocketSoundBathSDK",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "PocketSoundBathSDK", targets: ["PocketSoundBathSDK"]),
    ],
    targets: [
        .binaryTarget(
            name: "PocketSoundBathSDK",
            url: "https://github.com/MyerSoftSolutions/pocketsoundbath-ios/releases/download/0.1.0-rc.2/PocketSoundBathSDK.xcframework.zip",
            checksum: "fcd8eba038489e5374cca1c4654ca317525a32e5c442c4ea924c04b94e41fb61"
        ),
    ]
)

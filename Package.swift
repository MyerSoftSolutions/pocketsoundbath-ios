// swift-tools-version:5.9
// Pocket Sound Bath SDK 0.1.0-rc.1. Written by the SDK's release script: do not edit by hand.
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
            url: "https://github.com/MyerSoftSolutions/pocketsoundbath-ios/releases/download/0.1.0-rc.1/PocketSoundBathSDK.xcframework.zip",
            checksum: "fa07e053ebaa7c721a7135a6a0ef5197aa53c22b9274bc84a57088213c17a21a"
        ),
    ]
)

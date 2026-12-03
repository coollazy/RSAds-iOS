// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "RSAds",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "RSAds", targets: ["RSAds"]),
    ],
    targets: [
        .binaryTarget(
            name: "RSAds",
            url: "https://github.com/coollazy/RSAds-iOS/releases/download/0.2.1/RSAds.xcframework.zip",
            checksum: "8d69d449ad5ee3ec5be75d88941f283a5799eadef596403a84a2f0bfa97f26a7"
        ),
    ]
)

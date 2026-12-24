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
            url: "https://github.com/coollazy/RSAds-iOS/releases/download/0.5.1/RSAds.xcframework.zip",
            checksum: "24e8d5347c18390a6ab8ccc1fa68836636a45113650c137289c6cdd078b0b58a"
        ),
    ]
)

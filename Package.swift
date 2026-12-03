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
            url: "https://github.com/coollazy/RSAds-iOS/releases/download/0.2.0/RSAds.xcframework.zip",
            checksum: "5675dcb856fd8130d794b2a24598ec81f841d201d6a6674d382d0928a75552b8"
        ),
    ]
)

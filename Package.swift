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
            url: "https://github.com/coollazy/RSAds-iOS/releases/download/0.4.0/RSAds.xcframework.zip",
            checksum: "ebafc4c72c63f7dae82341a6103f0266ebaf29a4e5e5374f391bb746596051b7"
        ),
    ]
)

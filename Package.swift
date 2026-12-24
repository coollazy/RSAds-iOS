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
            url: "https://github.com/coollazy/RSAds-iOS/releases/download/0.5.0/RSAds.xcframework.zip",
            checksum: "f1431681272d43f67db4a1a5c89e65e83eaaf98d9140dcd26ccba8ee7ba63990"
        ),
    ]
)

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
            url: "https://github.com/coollazy/RSAds-iOS/releases/download/0.3.0/RSAds.xcframework.zip",
            checksum: "b5e3a47b50714cf0d026299b9d72e8727442b55115feaf4681486fb501ff8ae8"
        ),
    ]
)

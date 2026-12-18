// swift-tools-version: 6.0
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "abrevva",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        .library(name: "abrevva", targets: ["abrevva"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework"),
        .package(url: "https://github.com/evva-sfw/abrevva-sdk-ios.git", from: "4.0.0"),
        .package(url: "https://github.com/krzyzanowskim/CryptoSwift.git", exact: "1.10.0")
    ],
    targets: [
        .target(
            name: "AbrevvaFlutterCompatibility",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            path: "Sources/AbrevvaFlutterCompatibility",
            publicHeadersPath: "include"
        ),
        .target(
            name: "abrevva",
            dependencies: [
                .product(name: "FlutterFramework", package: "FlutterFramework"),
                .product(name: "AbrevvaSDK", package: "abrevva-sdk-ios"),
                .product(name: "CryptoSwift", package: "CryptoSwift"),
                "AbrevvaFlutterCompatibility"
            ],
            path: "Sources/abrevva"
        )
    ]
)

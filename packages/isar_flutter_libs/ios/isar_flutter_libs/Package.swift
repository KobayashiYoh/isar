// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "isar_flutter_libs",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        // Dart looks up isar_* symbols at runtime, so a static product would be stripped in release builds.
        .library(name: "isar-flutter-libs", type: .dynamic, targets: ["isar_flutter_libs"])
    ],
    dependencies: [
        .package(name: "FlutterFramework", path: "../FlutterFramework")
    ],
    targets: [
        .target(
            name: "isar_flutter_libs",
            dependencies: [
                "isar",
                .product(name: "FlutterFramework", package: "FlutterFramework")
            ],
            resources: [
                .process("PrivacyInfo.xcprivacy")
            ]
        ),
        .binaryTarget(
            name: "isar",
            path: "isar.xcframework"
        )
    ]
)

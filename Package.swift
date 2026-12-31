// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "iec-80000",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IEC 80000", targets: ["IEC 80000"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/iec-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "IEC 80000",
            dependencies: [
                .product(name: "IEC", package: "iec-publications")
            ]
        ),
        .testTarget(
            name: "IEC 80000 Tests",
            dependencies: [.target(name: "IEC 80000")]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}

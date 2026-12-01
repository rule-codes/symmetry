// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "symmetry",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "Symmetry",
            targets: ["Symmetry"]
        ),
        .library(
            name: "Symmetry Test Support",
            targets: ["Symmetry Test Support"]
        ),
        .library(name: "Symmetry Pair", targets: ["Symmetry Pair"]),
    ],
    traits: [
        .trait(name: "Pair", description: "Pair integration"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/pair", branch: "main"),
    ],
    targets: [
        .target(
            name: "Symmetry",
            dependencies: []
        ),
        .target(
            name: "Symmetry Test Support",
            dependencies: [.target(name: "Symmetry")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Symmetry Tests",
            dependencies: [
                .target(name: "Symmetry"),
                .target(name: "Symmetry Test Support"),
            ]
        ),
        .target(
            name: "Symmetry Pair",
            dependencies: [
                .target(name: "Symmetry"),
                .product(name: "Pair", package: "pair", condition: .when(traits: ["Pair"])),
            ]
        ),
        .testTarget(
            name: "Symmetry Pair Tests",
            dependencies: [
                .target(name: "Symmetry Pair"),
                .target(name: "Symmetry"),
                .product(name: "Pair", package: "pair", condition: .when(traits: ["Pair"])),
            ]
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

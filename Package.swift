// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "linter-rule",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [

        .library(
            name: "Linter Rule Structure",
            targets: ["Linter Rule Structure"]
        ),

        .library(
            name: "Linter Rule Memory",
            targets: ["Linter Rule Memory"]
        ),

        .library(
            name: "Linter Rule Testing",
            targets: ["Linter Rule Testing"]
        ),

        .library(
            name: "Linter Rule Idiom",
            targets: ["Linter Rule Idiom"]
        ),

        .library(
            name: "Linter Rule Suppression",
            targets: ["Linter Rule Suppression"]
        ),

        .library(
            name: "Linter Rule Platform",
            targets: ["Linter Rule Platform"]
        ),

        .library(
            name: "Linter Rule Throws",
            targets: ["Linter Rule Throws"]
        ),

        .library(
            name: "Linter Rule Concurrency",
            targets: ["Linter Rule Concurrency"]
        ),

        .library(
            name: "Linter Rule Scope",
            targets: ["Linter Rule Scope"]
        ),

        .library(
            name: "Linter Rule Package",
            targets: ["Linter Rule Package"]
        ),

        .library(
            name: "Linter Rule Test Support",
            targets: ["Linter Rule Test Support"]
        ),

        .library(
            name: "Linter Rule",
            targets: ["Linter Rule"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/lint",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/cardinal",
            branch: "main"
        ),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
        .package(url: "https://github.com/swiftlang/swift-syntax.git", "604.0.0"..<"605.0.0"),
    ],
    targets: [

        .target(
            name: "Linter Rule Structure",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Memory",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Testing",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Idiom",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Platform",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Throws",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Concurrency",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .target(name: "Linter Rule Scope"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Suppression",
            dependencies: [
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Package",
            dependencies: [
                .product(name: "File System", package: "file-system"),
                .product(name: "Lint", package: "lint"),
                .target(name: "Linter Rule Scope"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Scope",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "File System", package: "file-system"),
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule",
            dependencies: [
                .product(name: "Byte", package: "byte"),
                .product(name: "Lint", package: "lint"),
                .target(name: "Linter Rule Idiom"),
                .target(name: "Linter Rule Memory"),
                .target(name: "Linter Rule Package"),
                .target(name: "Linter Rule Platform"),
                .target(name: "Linter Rule Structure"),
                .target(name: "Linter Rule Suppression"),
                .target(name: "Linter Rule Testing"),
                .target(name: "Linter Rule Throws"),
                .target(name: "Linter Rule Concurrency"),
                .product(name: "SwiftParser", package: "swift-syntax"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .target(
            name: "Linter Rule Test Support",
            dependencies: [
                .target(name: "Linter Rule"),
                .product(name: "File System Test Support", package: "file-system"),
            ],
            path: "Tests/Support"
        ),

        .testTarget(
            name: "Linter Rule Structure Tests",
            dependencies: [
                .target(name: "Linter Rule Structure"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "Linter Rule Memory Tests",
            dependencies: [
                .target(name: "Linter Rule Memory"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "Linter Rule Testing Tests",
            dependencies: [
                .target(name: "Linter Rule Testing"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Idiom Tests",
            dependencies: [
                .target(name: "Linter Rule Idiom"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Package Tests",
            dependencies: [
                .target(name: "Linter Rule Package"),
                .target(name: "Linter Rule Scope"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Platform Tests",
            dependencies: [
                .target(name: "Linter Rule Platform"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Concurrency Tests",
            dependencies: [
                .target(name: "Linter Rule Concurrency"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Throws Tests",
            dependencies: [
                .target(name: "Linter Rule Throws"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Scope Tests",
            dependencies: [
                .target(name: "Linter Rule Scope"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "Lint", package: "lint"),
                .product(name: "SwiftSyntax", package: "swift-syntax"),
            ]
        ),

        .testTarget(
            name: "Linter Rule Suppression Tests",
            dependencies: [
                .target(name: "Linter Rule Suppression"),
                .target(name: "Linter Rule Test Support"),
                .product(name: "SwiftParser", package: "swift-syntax"),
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

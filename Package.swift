// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "manifest-executable",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Manifest Executable", targets: ["Manifest Executable"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/manifest", branch: "main", traits: ["Parser"]),
        .package(url: "https://github.com/rule-codes/package", branch: "main"),
        .package(url: "https://github.com/rule-codes/package-manager", branch: "main"),
        .package(url: "https://github.com/rule-codes/package-registry", branch: "main"),
        .package(url: "https://github.com/rule-codes/path", branch: "main"),
        .package(url: "https://github.com/rule-codes/uri", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/file-system", branch: "main"),
        .package(url: "https://github.com/rule-codes/git", branch: "main"),
        .package(url: "https://github.com/rule-codes/process", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Manifest Executable",
            dependencies: [
                .product(name: "Manifest", package: "manifest"),
                .product(name: "Package", package: "package"),
                .product(name: "Package Manager Model", package: "package-manager"),
                .product(name: "Package Registry", package: "package-registry"),
                .product(name: "URI", package: "uri"),
                .product(name: "File System", package: "file-system"),
                .product(name: "Process", package: "process"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "Manifest Executable Tests",
            dependencies: [
                .product(name: "File System", package: "file-system"),
                .product(name: "File System Test Support", package: "file-system"),
                .product(name: "Process", package: "process"),
                .product(name: "Git", package: "git"),
                .target(name: "Manifest Executable"),
                .product(name: "Package Manager Model", package: "package-manager"),
                .product(name: "Package Registry", package: "package-registry"),
                .product(name: "Path", package: "path"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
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

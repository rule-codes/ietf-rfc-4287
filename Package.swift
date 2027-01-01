// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-4287",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IETF RFC 4287",
            targets: ["IETF RFC 4287"]
        ),
        .library(
            name: "IETF RFC 4287 XML",
            targets: ["IETF RFC 4287 XML"]
        ),
    ],
    traits: [
        .trait(name: "W3CXML", description: "IETF RFC 4287 XML: a feed as a W3C XML element")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/calendar", branch: "main", traits: ["Gregorian"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-2822", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3987", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4648", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5646", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/version", branch: "main"),
        .package(url: "https://github.com/rule-codes/binary", branch: "main", traits: ["Serializer"]),
        .package(url: "https://github.com/rule-codes/w3c-xml", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 4287",
            dependencies: [
                .product(name: "Product Macro", package: "product"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 2822", package: "ietf-rfc-2822"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3339 Standard Library Integration", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987"),
                .product(name: "IETF RFC 4648", package: "ietf-rfc-4648"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Version", package: "version"),
            ]
        ),
        .target(
            name: "IETF RFC 4287 XML",
            dependencies: [
                .target(name: "IETF RFC 4287"),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 2822", package: "ietf-rfc-2822", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 3987", package: "ietf-rfc-3987", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646", condition: .when(traits: ["W3CXML"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["W3CXML"])),
                .product(name: "Cardinal", package: "cardinal", condition: .when(traits: ["W3CXML"])),
                .product(name: "Ordinal", package: "ordinal", condition: .when(traits: ["W3CXML"])),
                .product(name: "Version", package: "version", condition: .when(traits: ["W3CXML"])),
            ]
        ),
        .testTarget(
            name: "IETF RFC 4287 XML Tests",
            dependencies: [
                .product(name: "Calendar Gregorian", package: "calendar"),
                .target(name: "IETF RFC 4287"),
                .target(name: "IETF RFC 4287 XML"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "IETF RFC 2822", package: "ietf-rfc-2822"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Version", package: "version"),
                .product(name: "W3C XML", package: "w3c-xml", condition: .when(traits: ["W3CXML"])),
            ]
        ),
        .testTarget(
            name: "IETF RFC 4287 Tests",
            dependencies: [
                .product(name: "Calendar Gregorian", package: "calendar"),
                .target(name: "IETF RFC 4287"),
                .product(name: "Binary", package: "binary"),
                .product(name: "IETF RFC 2822", package: "ietf-rfc-2822"),
                .product(name: "IETF RFC 5646", package: "ietf-rfc-5646"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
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

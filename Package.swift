// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "H3SPDFCore",
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "h3s_pdf_sdk",
            targets: ["h3s_pdf_sdk"]
        ),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .binaryTarget(
            name: "h3s_pdf_sdk",
            url: "https://github.com/h3sventures/h3s-pdf-core/releases/download/v0.1.0/h3s_pdf_sdk.xcframework.zip",
            checksum: "b2b5371948db9fdafdca90acd3b2b0ad2584284ec163192d6b8c0235285f9f6f"
        ),

    ]
)

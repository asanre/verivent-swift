// swift-tools-version: 5.9
//
// Rendered by the `publish` workflow into asanre/verivent-swift — the placeholders become the release
// asset's URL and checksum. Never edit the rendered copy: this file and Sources/ are the source of
// truth, and the generated repo is overwritten on every release.
import PackageDescription

let package = Package(
    name: "Verivent",
    platforms: [.iOS(.v14)],
    products: [
        .library(name: "Verivent", targets: ["Verivent"]),
        .library(name: "VeriventUITesting", targets: ["VeriventUITesting"]),
    ],
    targets: [
        .binaryTarget(
            name: "VeriventKit",
            url: "https://github.com/asanre/verivent/releases/download/v0.12.0/VeriventKit.xcframework.zip",
            checksum: "11d72646003cf3e5a0b7154162cab85a0e9e7a249b40c742e7f00f2e19045840"
        ),
        .target(name: "Verivent", dependencies: ["VeriventKit"]),
        // For UI test targets: only XCTest and URLSession, nothing of Verivent in the test runner.
        .target(name: "VeriventUITesting"),
    ]
)

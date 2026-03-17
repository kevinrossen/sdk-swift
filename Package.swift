// swift-tools-version: 5.7
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BitBetterVaultSdk",
    platforms: [
        .iOS(.v13),
    ],
    products: [
        .library(
            name: "BitBetterVaultSdk",
            targets: ["BitBetterVaultSdk", "BitwardenFFI"]),
    ],
    dependencies: [
    ],
    targets: [
        .target(
            name: "BitBetterVaultSdk",
            dependencies: ["BitwardenFFI"],
            swiftSettings: [.unsafeFlags(["-suppress-warnings"])]),
        .testTarget(
            name: "BitBetterVaultSdkTests",
            dependencies: ["BitBetterVaultSdk"]),
        .binaryTarget(
            name: "BitwardenFFI",
            url: "https://github.com/bitwarden/sdk-swift/releases/download/v2.0.0-4735-26e2b10/BitwardenFFI-2.0.0-26e2b10.xcframework.zip",
            checksum: "9a8d2554aaca4af461f69b5e1cc626c7866af26ed9ca02f1caa173560e4ae635"),
    ]
)

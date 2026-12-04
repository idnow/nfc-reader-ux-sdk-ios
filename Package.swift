// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "NFCReaderUX",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        // UIKit integration: `import NFCReaderUX` and `NFCReadingUX.startNFCReading(parentViewController:...)`.
        .library(
            name: "NFCReaderUXUIKit",
            targets: ["NFCReaderUXUIKitWrapper"]
        ),
        // SwiftUI integration: `import NFCReaderUXSwiftUI` and `NFCReaderUXView` / `.nfcReaderUX(isPresented:...)`.
        .library(
            name: "NFCReaderUXSwiftUI",
            targets: ["NFCReaderUXSwiftUIWrapper"]
        ),
        // Legacy product name, kept for existing integrations. Same as `NFCReaderUXUIKit`.
        .library(
            name: "NFCReaderUXLibrary",
            targets: ["NFCReaderUXUIKitWrapper"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/idnow/nfc-reader-sdk-ios.git", exact: "1.6.0"),
        .package(url: "https://github.com/idnow/sunflower-sdk-ios.git", exact: "2.3.2"),
    ],
    targets: [
        .binaryTarget(
            name: "NFCReaderUXLibrary",
            url: "https://github.com/idnow/nfc-reader-ux-sdk-ios/releases/download/1.6.0/NFCReaderUX.xcframework.zip",
            checksum: "70e57faf776de01802fc3707bb9339d9da468b2074ea75814a9b31291634084a"
        ),
        .binaryTarget(
            name: "NFCReaderUXSwiftUILibrary",
            url: "https://github.com/idnow/nfc-reader-ux-sdk-ios/releases/download/1.6.0/NFCReaderUXSwiftUI.xcframework.zip",
            checksum: "bdec3c28c6b2bf9ab53554b1d98ad78781a4f60ca402cb4ef52feaf8010db3b3"
        ),
        .target(
            // SwiftUI target which contains the NFCReaderUX screens and their dependencies (NFCReader and SunflowerSwiftUI).
            name: "NFCReaderUXSwiftUIWrapper",
            dependencies: [
                "NFCReaderUXSwiftUILibrary",
                .product(name: "NFCReaderLibrary", package: "nfc-reader-sdk-ios"),
                .product(name: "SunflowerSwiftUI", package: "sunflower-sdk-ios"),
            ],
            path: "sources-swiftui"
        ),
        .target(
            // UIKit target: a thin UIKit entry point hosting the SwiftUI screens.
            name: "NFCReaderUXUIKitWrapper",
            dependencies: [
                "NFCReaderUXLibrary",
                "NFCReaderUXSwiftUIWrapper",
            ],
            path: "sources"
        ),
    ]
)

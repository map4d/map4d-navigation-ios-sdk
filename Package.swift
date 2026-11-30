// swift-tools-version:5.3
import PackageDescription

let package = Package(
    name: "Map4dNavigation",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "Map4dNavigation", targets: ["Map4dNavigation", "Map4dNavigationDependencies"])
    ],
    dependencies: [
        .package(url: "https://github.com/map4d/map4d-map-ios-sdk.git", .upToNextMinor(from: "3.4.0")),
        .package(url: "https://github.com/map4d/map4d-services-ios-sdk.git", .upToNextMinor(from: "2.6.0"))
    ],
    targets: [
        .target(
            name: "Map4dNavigationDependencies",
            dependencies: [
                "Map4dNavigation",
                .product(name: "Map4dMap", package: "map4d-map-ios-sdk"),
                .product(name: "Map4dServices", package: "map4d-services-ios-sdk")
            ],
            path: "Sources/Map4dNavigationDependencies",
            publicHeadersPath: "include"
        ),
        .binaryTarget(
            name: "Map4dNavigation",
            url: "https://github.com/map4d/map4d-navigation-ios-sdk/releases/download/1.4.1/Map4dNavigation-1.4.1.xcframework.zip",
            checksum: "90fd0c7ab35fca2bbdfa27d3e54be37d49bd2e740e92b3260954cd0d804ae200"
        )
    ]
)

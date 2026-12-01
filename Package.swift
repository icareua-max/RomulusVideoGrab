// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "RomulusVideoGrab",
    platforms: [.macOS(.v13)],
    targets: [
        .executableTarget(name: "RomulusVideoGrab", path: "Sources/RomulusVideoGrab")
    ]
)

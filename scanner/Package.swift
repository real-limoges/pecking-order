import PackageDescription

let strict: [SwiftSetting] = [.treatAllWarnings(as: .error)]

let package = Package(
    name: "scanner",
    platforms: [.macOS(.v26)],
    targets: [
        .target(name: "ScannerCore", swiftSettings: strict),
        .executableTarget(name: "scanner", dependencies: ["ScannerCore"], swiftSettings: strict),
        .testTarget(name: "ScanerCoreTests", dependencies: ["ScannerCore"], swiftSettings: strict),
    ]
)

// swift-tools-version: 6.0
import PackageDescription

/// 全 App 唯一的主题色来源：色板（`ThemePalette`）、预设（`ThemePreset`）、
/// 切换器（`ThemeStore`）。App target 与 `ZipVanePreviewUI` 都依赖它，
/// 保证「改一处、全局生效」，后续加主题切换只在这里加预设。
let package = Package(
    name: "ZipVaneTheme",
    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],
    products: [
        .library(name: "ZipVaneTheme", targets: ["ZipVaneTheme"])
    ],
    targets: [
        .target(
            name: "ZipVaneTheme",
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
        .testTarget(
            name: "ZipVaneThemeTests",
            dependencies: ["ZipVaneTheme"],
            swiftSettings: [.swiftLanguageMode(.v5)]
        )
    ]
)

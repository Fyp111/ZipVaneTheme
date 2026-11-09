import SwiftUI

#if canImport(UIKit)
import UIKit
#elseif canImport(AppKit)
import AppKit
#endif

/// 一套完整的主题色板。
///
/// **这是全 App 唯一的颜色定义处**。App 的 `Theme`、预览器的 `PreviewPalette`
/// 都只是它的门面（facade），任何新颜色都应该先加到这里，不要在视图里写裸色值。
///
/// 色板分三层：
/// 1. 品牌层：`accent`（填充） / `accentInk`（文字与图标） / `accentLight` / `heroGradient`；
/// 2. 分类层：文件类型、压缩格式徽标用的语义色；
/// 3. 表面层：`canvas` 页面底色 / `card` 卡片底 / `stroke` 分隔线。
///
/// 深浅色差异在算色板时就固化成动态色，视图侧不需要判断 `colorScheme`。
public struct ThemePalette: Sendable, Equatable, Identifiable {
    /// 稳定标识，切换主题时用它持久化。
    public let id: String
    /// 展示名（设置页的主题列表用；暂不进 L10n 表，随主题一起新增）。
    public let displayName: String

    // MARK: 品牌层

    /// 品牌主色。**只当填充色用**：按钮渐变、进度环、选中底色、光斑。
    public let accent: Color
    /// 品牌色的浅化版，用于深色底上的高亮与媒体类图标。
    public let accentLight: Color
    /// 品牌色的「文字版」：浅色模式下压深一档，保证小字对比度 ≥ 3:1；深色模式回品牌色。
    public let accentInk: Color
    /// 品牌渐变的起点（比 `accent` 深一档，为白字留对比度）。
    public let gradientStart: Color
    /// 品牌渐变的终点（通常就是 `accent`）。
    public let gradientEnd: Color

    // MARK: 分类层

    public let mint: Color
    public let amber: Color
    public let coral: Color
    public let sky: Color
    public let grape: Color
    public let slate: Color
    public let plum: Color
    public let steel: Color

    // MARK: 表面层

    /// 页面底色。
    public let canvas: Color
    /// 卡片 / 列表行底色。
    public let card: Color
    /// 极淡的分隔与描边。
    public let stroke: Color

    /// 多选时「已选中」的底色：在卡片底上压一层中性灰。
    ///
    /// 用 `.primary` 的低不透明度而不是固定色值——浅色模式压出灰、深色模式
    /// 压出浅灰，两套外观都还是「比旁边深/浅一档」，不需要维护两个色值。
    public var selectionFill: Color { Color.primary.opacity(0.07) }

    /// 品牌渐变。填充用，白字压在上面仍有 ~3.2:1。
    public var heroGradient: LinearGradient {
        LinearGradient(
            colors: [gradientStart, gradientEnd],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }

    /// 用十六进制色值构造一套色板（深浅色差异在这里固化）。
    public init(
        id: String,
        displayName: String,
        accent: UInt32,
        accentLight: UInt32,
        accentInkLight: UInt32,
        gradientStart: UInt32,
        gradientEnd: UInt32,
        mint: UInt32,
        amber: UInt32,
        coral: UInt32,
        sky: UInt32,
        grape: UInt32,
        slate: UInt32,
        plum: UInt32,
        steel: UInt32,
        canvasLight: UInt32,
        canvasDark: UInt32,
        cardLight: UInt32,
        cardDark: UInt32
    ) {
        self.id = id
        self.displayName = displayName

        let brand = Color(rgb: accent)
        self.accent = brand
        self.accentLight = Color(rgb: accentLight)
        self.accentInk = .adaptive(light: Color(rgb: accentInkLight), dark: brand)
        self.gradientStart = Color(rgb: gradientStart)
        self.gradientEnd = Color(rgb: gradientEnd)

        self.mint = Color(rgb: mint)
        self.amber = Color(rgb: amber)
        self.coral = Color(rgb: coral)
        self.sky = Color(rgb: sky)
        self.grape = Color(rgb: grape)
        self.slate = Color(rgb: slate)
        self.plum = Color(rgb: plum)
        self.steel = Color(rgb: steel)

        self.canvas = .adaptive(light: Color(rgb: canvasLight), dark: Color(rgb: canvasDark))
        self.card = .adaptive(light: Color(rgb: cardLight), dark: Color(rgb: cardDark))
        self.stroke = .adaptive(
            light: Color.black.opacity(0.05),
            dark: Color.white.opacity(0.08)
        )
    }
}

// MARK: - 便利构造

extension Color {
    /// `0x2DD586` 这种写法够直观，避免到处 `Color(red:green:blue:)` 三位小数。
    public init(rgb: UInt32) {
        self.init(
            .sRGB,
            red: Double((rgb >> 16) & 0xFF) / 255,
            green: Double((rgb >> 8) & 0xFF) / 255,
            blue: Double(rgb & 0xFF) / 255,
            opacity: 1
        )
    }

    /// 随深浅色自动切换的动态色。
    public static func adaptive(light: Color, dark: Color) -> Color {
        #if canImport(UIKit)
        return Color(uiColor: UIColor { traits in
            UIColor(traits.userInterfaceStyle == .dark ? dark : light)
        })
        #elseif canImport(AppKit)
        return Color(nsColor: NSColor(name: nil) { appearance in
            let isDark = appearance.bestMatch(from: [.aqua, .darkAqua]) == .darkAqua
            return NSColor(isDark ? dark : light)
        })
        #else
        return light
        #endif
    }
}

import Foundation

/// 内置主题预设。
///
/// 加新主题只需要在这里追加一套 `ThemePalette` 并放进 `all`；
/// 设置页的切换列表、`ThemeStore` 的持久化都自动跟上，不需要改视图。
public enum ThemePreset {
    /// 默认主题：品牌绿 #2DD586。页面底色 #FAFAFA。
    public static let brandGreen = ThemePalette(
        id: "brandGreen",
        displayName: "品牌绿",
        accent: 0x2DD586,
        accentLight: 0x63E8A8,
        accentInkLight: 0x0B9A5C,
        gradientStart: 0x10A565,
        gradientEnd: 0x2DD586,
        mint: 0x3DC7B5,
        amber: 0xFAA84D,
        coral: 0xFA707F,
        sky: 0x5999FA,
        grape: 0x8C73D9,
        slate: 0x738C9E,
        plum: 0x856BB8,
        steel: 0x6B9EB3,
        canvasLight: 0xFAFAFA,
        canvasDark: 0x0E0F17,
        cardLight: 0xFFFFFF,
        cardDark: 0x1C1D29
    )

    /// 全部可用主题（顺序即设置页展示顺序，首个为出厂默认）。
    public static let all: [ThemePalette] = [
        brandGreen
    ]
}

import Foundation
import Observation

/// 主题切换器：持有当前色板，负责持久化。
///
/// 读色板的地方（App 的 `Theme`、预览器的 `PreviewPalette`）都通过
/// `ThemeStore.shared.current` 取值，所以**换主题只要动这里**。
///
/// 切换生效方式：根视图观察本对象，色板变化时给内容树换 `id`，
/// 让所有读静态色值的视图重新求值（详见 `ZipVaneApp`）。
@Observable
public final class ThemeStore: @unchecked Sendable {
    public static let shared = ThemeStore()

    /// 可选主题，顺序即展示顺序。
    public let presets: [ThemePalette]
    /// 当前主题。
    public private(set) var current: ThemePalette

    @ObservationIgnored private let defaults: UserDefaults
    @ObservationIgnored private let defaultsKey: String

    public init(
        presets: [ThemePalette] = ThemePreset.all,
        defaults: UserDefaults = .standard,
        defaultsKey: String = "zipvane.theme.preset"
    ) {
        let list = presets.isEmpty ? ThemePreset.all : presets
        self.presets = list
        self.defaults = defaults
        self.defaultsKey = defaultsKey
        let saved = defaults.string(forKey: defaultsKey)
        self.current = list.first { $0.id == saved } ?? list[0]
    }

    /// 按 id 切换并持久化；未知 id 忽略。
    public func select(id: String) {
        guard current.id != id, let match = presets.first(where: { $0.id == id }) else { return }
        current = match
        defaults.set(match.id, forKey: defaultsKey)
    }

    /// 切回出厂默认并清掉持久化记录。
    public func reset() {
        current = presets[0]
        defaults.removeObject(forKey: defaultsKey)
    }
}

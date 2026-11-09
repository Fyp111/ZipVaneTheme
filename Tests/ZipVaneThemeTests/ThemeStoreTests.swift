import XCTest
@testable import ZipVaneTheme

final class ThemeStoreTests: XCTestCase {
    private func makeDefaults() -> UserDefaults {
        let suite = "ZipVaneThemeTests.\(UUID().uuidString)"
        return UserDefaults(suiteName: suite)!
    }

    func testDefaultIsBrandGreen() {
        let store = ThemeStore(defaults: makeDefaults())
        XCTAssertEqual(store.current.id, "brandGreen")
        XCTAssertEqual(store.presets.first?.id, "brandGreen")
    }

    func testSelectPersistsAndRestores() {
        let defaults = makeDefaults()
        let store = ThemeStore(defaults: defaults)
        store.select(id: "brandGreen")
        XCTAssertEqual(store.current.id, "brandGreen")

        // 未知 id 不改变当前主题。
        store.select(id: "does-not-exist")
        XCTAssertEqual(store.current.id, "brandGreen")

        let restored = ThemeStore(defaults: defaults)
        XCTAssertEqual(restored.current.id, "brandGreen")

        restored.reset()
        XCTAssertNil(defaults.string(forKey: "zipvane.theme.preset"))
    }

    func testBrandTokensMatchDesignSpec() {
        let palette = ThemePreset.brandGreen
        XCTAssertEqual(palette.id, "brandGreen")
        XCTAssertEqual(palette.displayName, "品牌绿")
        // 填充色与文字色必须是两个值，否则小字会缺对比度。
        XCTAssertNotEqual(palette.accent, palette.accentInk)
    }

    func testPresetIdentifiersAreUnique() {
        let ids = ThemePreset.all.map(\.id)
        XCTAssertEqual(Set(ids).count, ids.count)
    }
}

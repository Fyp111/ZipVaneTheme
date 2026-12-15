# ZipVaneTheme

[![CI](https://github.com/Fyp111/ZipVaneTheme/actions/workflows/ci.yml/badge.svg)](https://github.com/Fyp111/ZipVaneTheme/actions/workflows/ci.yml)

ZipVane 的主题基础包，统一管理色板、主题预设和主题切换状态。

## 定位（先看这里）

- **一句话**：ZipVane 的**外观底座**——集中管理色板和主题预设，一处切换、全局生效且持久化。
- **它解决什么**：把散落在各视图里的私有色值收敛成语义色板；换主题只需动 `ThemeStore.shared.current`，不必逐屏改颜色。
- **在体系中的位置**：最底层、**零依赖**；主要被 `ZipVanePreview`（预览界面配色）使用，App 自身主题也取自这里。
- **什么时候用**：定义/切换整套 App 的配色；给预览等组件提供随主题变化的语义色。
- **什么时候不用**：单个组件写死的一种颜色、与主题切换无关的纯逻辑。
- **体系全图**：见 [ZipVaneKit 的整套体系地图](https://github.com/Fyp111/ZipVaneKit#整套体系地图)。

## 平台

- iOS 17+
- macOS 14+

## 安装

```swift
dependencies: [
    .package(url: "https://github.com/Fyp111/ZipVaneTheme.git", from: "0.1.0")
]
```

## 产品

| Product | 说明 |
| --- | --- |
| `ZipVaneTheme` | 主题色板、预设与主题状态管理 |

## 测试

```bash
swift test
```

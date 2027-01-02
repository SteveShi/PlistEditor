<div align="center">

# PlistEditor

[English](README.md) · **简体中文**

参照 **PlistEdit Pro** 的原生 macOS 属性列表编辑器——上方是 `键 / 类型 / 值` 三列大纲树，下方是与之同步的语法高亮源码视图。使用 SwiftUI 与 Swift 6 构建。

<br>

<img src="docs/images/editor-light.png" alt="PlistEditor 浅色模式主界面，展示 Info.plist 大纲树与 XML 源码视图" width="860">

</div>

## 界面预览

<table>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/editor-dark-find.png" alt="PlistEditor 深色模式编辑 JSON 并打开查找替换栏" width="100%">
      <br>
      <sub>深色模式 · JSON 语法高亮与查找替换（<code>⌘F</code>）</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/preferences-browser.png" alt="偏好设置浏览器窗口，展示模拟样例文件列表" width="100%">
      <br>
      <sub>偏好设置浏览器（<code>⇧⌘B</code>），支持自定义目录</sub>
    </td>
  </tr>
</table>

<div align="center">
  <img src="docs/images/settings-display.png" alt="PlistEditor 设置窗口显示标签页，包含主题切换、字体、排序、XML 标签着色与 JSON 格式" width="420">
  <br>
  <sub>设置（<code>⌘,</code>）→ 显示：主题、字体、排序、XML 标签着色与 JSON 格式</sub>
</div>

> 以上截图均使用完全脱敏的模拟样例文件（`Notes Studio`、`SampleWorkspace`、`com.example.*`）。

## 功能

- **双重表示**——既能以可折叠的 `键 / 类型 / 值` 大纲编辑，也能直接编辑源码文本，两者保持同步。
- **七种属性列表类型**——`Array`、`Dictionary`、`Boolean`、`Data`、`Date`、`Number`、`String`。可原地改类型，并尽力转换原值。
- **按类型适配的值编辑器**——行内文本框、布尔 `YES/NO` 菜单、等宽 `Date` 与十六进制 `Data` 字段，以及「编辑值」弹窗与「设为默认值」。
- **结构编辑与上下文菜单**——新建同级、新建子级、复制、删除、多选，支持右键菜单「设为默认值」「复制为（`XML` / `Binary` / `JSON`）」「排序键」「排序值」及工具栏「按子键排序」。
- **跨文档剪切 / 拷贝 / 粘贴**——通过系统剪贴板支持保留字典键的自定义格式、标准 `NSPropertyListPboardType` 及纯文本回退；在文本输入态自动将标准编辑快捷键转发至系统焦点。
- **拖拽**——重排与重新归属节点（含循环检测），完全可撤销。
- **键盘导航与无障碍**——`→` 展开或进入首个子节点、`←` 收起或跳转至父节点，可选回车编辑下一行；为纯图标按钮与大纲展开箭头提供 VoiceOver 标签与展开/收起状态播报。
- **多格式**——读写 XML、二进制、JSON（可读取 OpenStep/旧式 ASCII）；已注册至 macOS「打开方式」（Property List、JSON、XML）。
- **源码同步面板**——XML/JSON 语法高亮，`自动同步文本`、手动 `同步文本`（大纲→文本）与 `同步大纲`（文本→大纲，解析错误含行号）。
- **查找替换**——`⌘F` 搜索键与值、`⌘G` / `⇧⌘G` 跳转匹配项，替换单个或全部。
- **View As**——将 **Number** 重解释为 `Decimal`、`Hex`、`OSType`、`Storage Size`、`HH:MM:SS`；将 **Data** 重解释为 `Hex`、`UTF-8 String`、`ASCII String`、`Base64`，以及只读的 `UInt16` / `UInt32` / `Float32` 大小端字节序视图。
- **结构定义**——按文件名自动匹配，提供原生键自动补全与描述提示，内置 4 份定义：
  - `Info.plist`（23 个键）
  - `*.entitlements`（16 个键）
  - `.GlobalPreferences.plist` / `GlobalPreferences.plist` / `com.apple.globalpreferences.plist`（15 个键）
  - `LaunchServices.plist` / `com.apple.LaunchServices*.plist`（6 个键）
- **偏好设置浏览器**（`⇧⌘B`）——异步扫描用户偏好设置、系统偏好设置、沙盒容器、群组容器及持久化的自定义文件夹（右键移除）。支持扩展名过滤、实时搜索、列排序、方向键导航、双击或回车打开，以及右键「打开 / 在访达中显示」。
- **外部文件监听**——监听打开文件的写入、重命名与删除事件（兼容原子保存，自动忽略自身保存），按设置弹窗询问重载或静默刷新。
- **主题切换与 macOS 26 Liquid Glass**——支持「跟随系统 / 浅色 / 深色」主题切换，实时刷新所有窗口与源码编辑器；渐进适配 macOS 26 原生 Liquid Glass（`ToolbarSpacer`、`GlassEffectContainer` / `.glassEffect`、`.buttonStyle(.glass)`），同时兼容 macOS 14+。
- **偏好设置**（`⌘,`）——含「通用 / 显示 / 浏览」三个标签页：界面语言、默认格式与类型、打开时展开方式、激活时动作、自动保存开关、外部变更重载提醒、按键记忆格式化器、回车编辑下一行、主题、大纲/文本/浏览器字体、大小写敏感与数字排序、XML 标签着色、JSON 显示/保存缩进及浏览器扩展名过滤。
- **双语界面与自动更新**——内置英文与简体中文界面并支持应用内语言切换（数据术语如类型名、`Root`、`Item N`、值摘要保持英文，与 Xcode / PlistEdit Pro 一致）；内置 **Sparkle 2.x** 应用内自动更新。

## 快捷键

| 操作 | 快捷键 |
| --- | --- |
| 新建同级 | `⌘↩` |
| 新建子级 | `⌥⌘↩` |
| 复制（原地副本） | `⌘D` |
| 删除 | `⌘⌫` |
| 剪切 / 拷贝 / 粘贴 | `⌘X` / `⌘C` / `⌘V` |
| 排序键 | `⌃⌘S` |
| 查找 / 下一个 / 上一个 | `⌘F` / `⌘G` / `⇧⌘G` |
| 展开 / 进入首个子节点 | `→` |
| 收起 / 返回父节点 | `←` |
| 偏好设置浏览器 | `⇧⌘B` |
| 设置 | `⌘,` |

## 安装

通过 [Homebrew](https://brew.sh)：

```bash
brew tap SteveShi/tap
brew install --cask plisteditor
```

也可以直接从 [GitHub Releases](https://github.com/SteveShi/PlistEditor/releases/latest) 下载 Universal 或 Apple Silicon 的 `.dmg` / `.zip` 安装包，后续可通过 Sparkle 在应用内自动更新。

## 从源码构建

需要 macOS 14+、Xcode 16+（Swift 6）与 [XcodeGen](https://github.com/yonbergman/xcodegen)。Xcode 工程由 `project.yml` 生成，不纳入版本库；**Sparkle 2.x** 依赖通过 Swift Package Manager 自动解析。

```bash
brew install xcodegen
xcodegen generate
open PlistEditor.xcodeproj
# 或命令行编译（本地免签名构建）：
xcodebuild -project PlistEditor.xcodeproj -scheme PlistEditor -configuration Debug -destination 'platform=macOS' build CODE_SIGN_ALLOWED=NO
```

## 与 PlistEdit Pro 的对照

PlistEdit Pro 随包内含一组私有与第三方框架，本项目以原生方案对应替代：

| PlistEdit Pro 框架 | 用途 | 本项目对应 |
| --- | --- | --- |
| `BWFoundation` / `BWAppKit` / `BWViewControllers` | 私有 Foundation/AppKit 扩展与视图控制器基建 | 原生 SwiftUI + 少量 AppKit 桥接 |
| `BWAppleEvents` | AppleScript / Apple Events 自动化 | 路线图 |
| `BWFileWatching` | 监听磁盘文件外部变更 / revert | 已实现（基于 GCD `DispatchSource` 的 `FileWatcher`，兼容原子保存） |
| `BWRegistration` | 许可证 / 注册 | 不需要（开源） |
| `SBJson` | 早期 JSON 解析 | Foundation `JSONSerialization` |
| `Sentry` | 崩溃 / 错误上报 | 可选，预留接入点 |
| `Sparkle` | 应用内自动更新 | 已实现（SPM `Sparkle` 2.x + GitHub Releases appcast） |

## 路线图

- AppleScript 脚本字典与 `pledit` 命令行工具
- OpenStep（旧式 ASCII）写出
- 更多内置结构定义与 Xcode 插件格式导入
- View As 的别名 / 书签变体

## 许可

基于 [Mozilla Public License 2.0 (MPL-2.0)](LICENSE) 开源。Copyright © 2026 轩楝 (Steve Shi).

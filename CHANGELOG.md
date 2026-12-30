# Changelog

## [1.2.0] - 2026-12-31

<div lang="en">

### Added
- Added application theme support (System, Light, and Dark) in Settings → Display, with live appearance refresh across all windows and the source editor when macOS switches between Light and Dark Mode.
- Adopted macOS 26 native Liquid Glass APIs progressively (`ToolbarSpacer(.fixed)` toolbar grouping, `GlassEffectContainer` + `.glassEffect` in the Find bar, and `.buttonStyle(.glass)` in the source sync bar) while maintaining macOS 14+ compatibility.
- Added standard macOS outline keyboard navigation: press Right Arrow (`→`) to expand or enter containers, and Left Arrow (`←`) to collapse or jump to the parent node.
- Enhanced Preferences Browser with full table row selection, arrow-key navigation, Return to open, full-row context menu (Open / Reveal in Finder), native double-click open, and persistent custom folders with right-click removal.

### Improved
- Aligned menu bar and shortcuts with Apple macOS HIG: moved Cut/Copy/Paste (`⌘X`/`⌘C`/`⌘V`) into the standard Edit menu with automatic responder forwarding during text editing, added Edit → Find (`⌘F` / `⌘G` / `⇧⌘G`), and reassigned Sort Keys to `⌃⌘S` to avoid conflicting with system Save As / Duplicate (`⇧⌘S`).
- Refined editor toolbar grouping by moving document actions out of `.navigation` into `.primaryAction`, adding active state indicators for Find and View By Subkey, and adding `.destructive` / `.defaultAction` / `.cancelAction` roles to alerts and popovers.
- Improved Settings window to size dynamically per tab, combined the XML tag coloring toggle and color picker onto one row, unified the Browsing tab with grouped form styling, and auto-focused newly added extension entries.
- Added VoiceOver accessibility labels and expanded/collapsed state announcements for icon-only buttons and outline disclosure chevrons.

### Fixed
- Fixed an issue where switching macOS between Light and Dark Mode under System theme failed to refresh all windows and source syntax highlighting.
- Fixed an issue where the selected sidebar item icon in Preferences Browser became invisible (accent color on accent highlight).
- Fixed a duplicate "Preferences Browser" entry in the Window menu.
- Fixed an issue where monospaced font styling was not applied to Date and Data cells in the outline view.

</div>

### Chinese

---

<div lang="zh">

### 新增功能
- 在「设置 → 显示」新增应用主题切换（跟随系统 / 浅色 / 深色），支持系统亮/暗模式切换时所有窗口与源码编辑器实时同步刷新。
- 渐进适配 macOS 26 原生 Liquid Glass API（工具栏 `ToolbarSpacer(.fixed)` 胶囊分组、查找栏 `GlassEffectContainer` + `.glassEffect`、源码同步条 `.buttonStyle(.glass)`），同时保持 macOS 14+ 向下兼容。
- 新增大纲树标准键盘导航：选中节点按右键（`→`）展开或进入首子节点，按左键（`←`）收起或返回父节点。
- 升级偏好设置浏览器：支持表格行选区与方向键浏览、回车打开、整行右键菜单（打开 / 在访达中显示）、原生双击打开，以及自定义文件夹持久化与右键移除。

### 优化与改进
- 遵循 Apple macOS HIG 规范优化菜单与快捷键：将剪切/拷贝/粘贴（`⌘X`/`⌘C`/`⌘V`）归位至标准「编辑」菜单并在文本编辑态自动转发至系统焦点；补充「编辑 → 查找」（`⌘F` / `⌘G` / `⇧⌘G`）；将「排序键」快捷键调整为 `⌃⌘S`，释放系统保留的 `⇧⌘S`。
- 优化工具栏分区与弹窗交互：编辑操作由 `.navigation` 归位至 `.primaryAction`；为查找和按子键排序补充激活态指示；重载提示标记破坏性按钮，编辑值与按子键排序弹窗支持草稿态与 `Esc` 取消。
- 优化设置窗口为随标签页自适应高度，将「为 XML 标签着色」开关与取色器合并同行，统一「浏览」页为分组表单并在新增扩展名时自动聚焦。
- 为纯图标按钮与大纲展开箭头补全 VoiceOver 无障碍语义及展开/收起状态播报。

### 修复
- 修复「跟随系统」主题下系统由亮色切至暗色（或反之）时，整体窗口及源码面板未能实时刷新颜色的问题。
- 修复偏好设置浏览器侧边栏选中项图标蓝底同色隐形的问题。
- 修复「窗口」菜单中重复出现两个「偏好设置浏览器」菜单项的问题。
- 修复大纲视图中 Date 与 Data 列等宽字体未生效的问题。

</div>

## [1.1.6] - 2026-10-12

<div lang="en">

### Fixed
- Fixed an issue where the Format popup button in the toolbar compressed into an empty pill displaying only arrows without text by replacing the toolbar picker with a native Menu.
- Cleaned up redundant duplicate chevron arrows on the Format menu button, keeping a single native dropdown indicator.
- Fixed an issue where edited documents did not show the macOS standard dark dirty-dot indicator inside the window close button (red dot) upon modifications.
- Improved the "View As" toolbar item by adding the standard `eye` system symbol and tooltip, clearly identifying its purpose even when disabled for unsupported node types.

</div>

### Chinese

---

<div lang="zh">

### 修复
- 修复了工具栏中文件格式切换器（Format Popup）文本被系统挤压、显示为空白胶囊按钮的问题（使用原生 Menu 彻底替代 Picker，根治 macOS 工具栏空间受限时的文字剥离问题）。
- 修复了格式切换按钮右侧多余出现两个箭头图标的问题，精简为原生单个下拉指示器。
- 修复了编辑修改文件时窗口关闭按钮（红点）未正常显示 macOS 经典深色“已编辑”圆点指示器（dirty dot）的问题。
- 优化了工具栏“查看为”（View As）按钮，增加标准眼睛图标及悬停提示，便于在未选中对应节点类型时识别其功能。

</div>

## [1.1.5] - 2026-09-20

<div lang="en">

### Fixed
- Fixed an issue where saving an edited document triggered an unintended external file reload, causing all expanded outline items to collapse and requiring a second Cmd+S to persist changes.
- Fixed an issue where edited documents did not show the macOS standard dark-dot/shadow edited indicator in the window close button.

</div>

### Chinese

---

<div lang="zh">

### 修复
- 修复了保存修改后的 plist 文件时触发自身写盘误重载、导致所有展开的大纲项被收起且需保存两次的问题。
- 修复了已编辑文件在窗口关闭按钮上未显示 macOS 默认淡灰色阴影（已编辑状态小黑点指示器）的问题。

</div>

## [1.1.4] - 2026-07-23

<div lang="en">

### Fixed
- Fixed Sparkle automatic update initialization error by embedding `SUFeedURL`, `SUPublicEDKey`, and Sparkle update settings directly into `Info.plist`.
- Implemented `feedURLString(for:)` in `SparkleUpdaterDelegate` for reliable update feed resolution.

</div>

### Chinese

---

<div lang="zh">

### 修复
- 修复了 Sparkle 自动更新初始化报错“未配置 SUFeedURL”的问题，将 `SUFeedURL`、`SUPublicEDKey` 及自动更新相关键补全至 `Info.plist`。
- 在 `SparkleUpdaterDelegate` 中实现了 `feedURLString(for:)` 委托方法，提供更可靠的 Appcast Feed 解析保障。

</div>

## [1.1.3] - 2026-07-23

<div lang="en">

### Refactored
- Deduplicated byte-decoding loops across integer and floating-point presentations (`ValueFormatter`).
- Consolidated selection helper logic and container traversal in outline view operations (`ContentView`).
- Cleaned up unreferenced legacy files.

</div>

### Chinese

---

<div lang="zh">

### 重构优化
- 重构并精简了 Data 数字/浮点数字节序转换的重复编解码逻辑 (`ValueFormatter`)。
- 提炼了编辑操作与上下文菜单中的节点选择和容器遍历辅助逻辑 (`ContentView`)。
- 清理了仓库根目录下的非必要残余文件。

</div>

## [1.1.2] - 2026-06-10

<div lang="en">

### Added
- Added context menus for outline view items with actions: Set to Default Value, Copy As (XML/Binary/JSON), Edit Value, and Sort Values.
- Associated the app with Property List, JSON, and XML file types to show up in macOS "Open With" menu.

</div>

### Chinese

---

<div lang="zh">

### 新增功能
- 为大纲视图中的节点项新增了右键上下文菜单，支持“设为默认值”、“复制为 (XML/Binary/JSON)”、“编辑值”和“排序值”等操作。
- 关联了属性列表 (Property List)、JSON 和 XML 文件类型，以支持在 macOS“打开方式”菜单中打开。

</div>

## [1.1.1] - 2026-06-10

<div lang="en">

### Fixed
- Fixed a startup crash on macOS 15+ (Sequoia) caused by Swift runtime class name reflection and custom `NSDocumentController` subclass pointer authentication (PAC) mismatch.

</div>

### Chinese

---

<div lang="zh">

### 修复
- 修复了在 macOS 15+ (Sequoia) 上由于 Swift 运行时类名反射以及自定义 `NSDocumentController` 子类导致指针认证 (PAC) 不匹配而引发的启动崩溃问题。

</div>

## [1.1.0] - 2026-06-10

<div lang="en">

### Added
- Added built-in structure definitions for `*.entitlements`, `LaunchServices.plist`, and `.GlobalPreferences.plist`.
- Supported copying, cutting, and pasting nodes across documents via system clipboard.
- Added "Sort Keys" command (Cmd+Shift+S) to sort dictionary keys alphabetically.
- Extended "View As" with UInt16/UInt32/Float32 Little/Big Endian byte-order presentations for Data.
- Added "View By Subkey" feature in the toolbar to temporarily sort outline nodes by a subkey value.
- Implemented Preferences Browser (Cmd+Shift+B) to easily find and open plist files in macOS preference directories.
- Added basic AppleScript support, exposing the `format` property of `document` to AppleScript (XML, binary, or JSON).

</div>

### Chinese

---

<div lang="zh">

### 新增功能
- 针对 `*.entitlements`、`LaunchServices.plist` 及 `.GlobalPreferences.plist` 新增了内置结构定义，支持键补全与描述提示。
- 支持通过系统剪贴板跨文档复制、剪切和粘贴节点（快捷键 Cmd+C / Cmd+X / Cmd+V）。
- 新增“排序键”命令（快捷键 Cmd+Shift+S），可对字典键按字母序重新排序。
- 扩展了“查看为”格式化器，新增 Data 的 UInt16/UInt32/Float32 大小端字节序展示。
- 新增“按子键排序”工具栏功能，可在大纲中临时按照子键的值对节点进行排序显示。
- 实现了“偏好设置浏览器”独立窗口（快捷键 Cmd+Shift+B），可快速查找并双击打开 macOS 偏好设置目录下的 plist 文件。
- 添加了基础 AppleScript 脚本支持，支持通过 AppleScript 读写 `document` 的 `format` 格式（XML、二进制或 JSON）。

</div>

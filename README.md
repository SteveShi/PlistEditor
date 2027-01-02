<div align="center">

# PlistEditor

**English** · [简体中文](README.zh-CN.md)

A native macOS property-list editor modeled on **PlistEdit Pro** — a three-column (`Key / Class / Value`) outline tree on top, with a synchronized, syntax-highlighted source view below. Built with SwiftUI and Swift 6.

<br>

<img src="docs/images/editor-light.png" alt="PlistEditor main editor in Light Mode showing an Info.plist outline tree and XML source view" width="860">

</div>

## Screenshots

<table>
  <tr>
    <td width="50%" align="center">
      <img src="docs/images/editor-dark-find.png" alt="PlistEditor in Dark Mode editing JSON with the Find and Replace bar" width="100%">
      <br>
      <sub>Dark Mode · JSON highlighting &amp; Find/Replace (<code>⌘F</code>)</sub>
    </td>
    <td width="50%" align="center">
      <img src="docs/images/preferences-browser.png" alt="Preferences Browser window showing filtered sample files" width="100%">
      <br>
      <sub>Preferences Browser (<code>⇧⌘B</code>) with custom folders</sub>
    </td>
  </tr>
</table>

<div align="center">
  <img src="docs/images/settings-display.png" alt="PlistEditor Settings window Display tab with theme switcher, fonts, sorting, XML tag color, and JSON formatting" width="420">
  <br>
  <sub>Settings (<code>⌘,</code>) → Display: theme, fonts, sorting, XML tag color &amp; JSON formatting</sub>
</div>

> All screenshots use synthetic demo files (`Notes Studio`, `SampleWorkspace`, `com.example.*`).

## Features

- **Dual representation** — edit as a collapsible `Key / Class / Value` outline *and* as raw source text, kept in sync.
- **All seven plist classes** — `Array`, `Dictionary`, `Boolean`, `Data`, `Date`, `Number`, `String`. Change a node's class in place with best-effort value conversion.
- **Per-type value editors** — inline text fields, a `YES/NO` menu for booleans, monospaced `Date` and hex `Data` fields, plus an `Edit Value` popover and `Set to Default Value`.
- **Structural editing & context menus** — add sibling, add child, duplicate, delete, multi-selection, `Copy As` (`XML` / `Binary` / `JSON`), `Sort Keys`, `Sort Values`, and `View By Subkey`.
- **Cross-document Copy / Cut / Paste** — uses the system pasteboard with a key-preserving custom type, standard `NSPropertyListPboardType`, and plain-text fallback; forwards standard Edit shortcuts when typing inside text fields.
- **Drag and drop** — reorder and re-parent nodes with cycle protection, fully undoable.
- **Keyboard navigation & accessibility** — expand/enter with `→`, collapse/jump to parent with `←`, optional Return-edits-next-row behavior, and VoiceOver labels for icon-only buttons and disclosure chevrons.
- **Multiple formats** — read & write XML, Binary, and JSON (reads OpenStep/old-style ASCII); registered in macOS **Open With** for Property List, JSON, and XML files.
- **Synced source pane** — XML/JSON syntax highlighting, `Automatically sync text`, manual `Sync text` (outline → text), and `Sync outline` (text → outline) with line-numbered parse errors.
- **Find & Replace** — `⌘F` to search keys and values, jump across matches (`⌘G` / `⇧⌘G`), and replace one or all.
- **View As** — reinterpret **Number** (`Decimal`, `Hex`, `OSType`, `Storage Size`, `HH:MM:SS`) and **Data** (`Hex`, `UTF-8 String`, `ASCII String`, `Base64`, plus read-only `UInt16`, `UInt32`, and `Float32` Little/Big Endian views).
- **Structure definitions** — native key autocompletion and descriptions matched by filename, bundled for:
  - `Info.plist` (23 keys)
  - `*.entitlements` (16 keys)
  - `.GlobalPreferences.plist` / `GlobalPreferences.plist` / `com.apple.globalpreferences.plist` (15 keys)
  - `LaunchServices.plist` / `com.apple.LaunchServices*.plist` (6 keys)
- **Preferences Browser** (`⇧⌘B`) — asynchronously scan User Preferences, System Preferences, Sandboxed Containers, Group Containers, and persistent custom folders (right-click to remove). Supports extension filtering, live search, sorting, keyboard navigation, double-click/Return to open, and context menu (`Open` / `Reveal in Finder`).
- **External file monitoring** — watches open files for write, rename, and delete events (atomic-save safe, ignores self-saves), prompting to reload or silently reverting according to preferences.
- **Themes & macOS 26 Liquid Glass** — System / Light / Dark appearance switcher with live refresh across all windows and the source editor. Progressively adopts macOS 26 Liquid Glass (`ToolbarSpacer`, `GlassEffectContainer` / `.glassEffect`, `.buttonStyle(.glass)`) while keeping macOS 14+ compatibility.
- **Preferences** (`⌘,`) — General, Display, and Browsing tabs covering UI language, default format & class, expand-on-open, activation action, autosaving toggle, revert prompt, remember formatter by key, Return edits next row, theme, outline/text/browser fonts, case-sensitive & numeric sorting, XML tag coloring, JSON display/save indentation, and browser extension filters.
- **Localized UI & auto-updates** — English and 简体中文 interface with an in-app language switch (data terms such as type names, `Root`, `Item N`, and value summaries stay in English, matching Xcode / PlistEdit Pro). Built-in automatic updates powered by **Sparkle 2.x**.

## Keyboard Shortcuts

| Action | Shortcut |
| --- | --- |
| New Sibling | `⌘↩` |
| New Child | `⌥⌘↩` |
| Duplicate | `⌘D` |
| Delete | `⌘⌫` |
| Cut / Copy / Paste | `⌘X` / `⌘C` / `⌘V` |
| Sort Keys | `⌃⌘S` |
| Find / Next / Previous | `⌘F` / `⌘G` / `⇧⌘G` |
| Expand / Enter first child | `→` |
| Collapse / Jump to parent | `←` |
| Preferences Browser | `⇧⌘B` |
| Settings | `⌘,` |

## Install

Via [Homebrew](https://brew.sh):

```bash
brew tap SteveShi/tap
brew install --cask plisteditor
```

Or download Universal / Apple Silicon (`.dmg` or `.zip`) builds directly from [GitHub Releases](https://github.com/SteveShi/PlistEditor/releases/latest). Subsequent updates are delivered in-app via Sparkle.

## Build from source

Requires macOS 14+, Xcode 16+ (Swift 6), and [XcodeGen](https://github.com/yonbergman/xcodegen). The Xcode project is generated from `project.yml` and is not checked in; the **Sparkle 2.x** Swift package is resolved automatically.

```bash
brew install xcodegen
xcodegen generate
open PlistEditor.xcodeproj
# or from the command line (unsigned local build):
xcodebuild -project PlistEditor.xcodeproj -scheme PlistEditor -configuration Debug -destination 'platform=macOS' build CODE_SIGNING_ALLOWED=NO
```

## How it compares to PlistEdit Pro

PlistEdit Pro bundles a set of private and third-party frameworks; this project replaces each with a native equivalent:

| PlistEdit Pro framework | Purpose | Replacement here |
| --- | --- | --- |
| `BWFoundation` / `BWAppKit` / `BWViewControllers` | Private Foundation/AppKit extensions and view-controller infrastructure | Native SwiftUI + small AppKit bridges |
| `BWAppleEvents` | AppleScript / Apple Events automation | Roadmap |
| `BWFileWatching` | Watch the file for external changes / revert | Implemented (`FileWatcher` via GCD `DispatchSource`, atomic-save aware) |
| `BWRegistration` | License / registration | Not needed (open source) |
| `SBJson` | Early JSON parsing | Foundation `JSONSerialization` |
| `Sentry` | Crash / error reporting | Optional, integration point reserved |
| `Sparkle` | In-app auto-update | Implemented (SPM `Sparkle` 2.x + GitHub Releases appcast) |

## Roadmap

- AppleScript scripting dictionary & a `pledit` CLI
- OpenStep (old-style ASCII) writing
- More bundled structure definitions & Xcode-plugin import
- Alias and bookmark `View As` variants

## License

Licensed under the [Mozilla Public License 2.0 (MPL-2.0)](LICENSE). Copyright © 2026 轩楝 (Steve Shi).

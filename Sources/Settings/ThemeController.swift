import AppKit

/// Controls application-wide appearance (Aqua vs. Dark Aqua vs. System default).
/// Uses `NSApp.appearance` as the single source of truth instead of SwiftUI's
/// `.preferredColorScheme`, because setting `.preferredColorScheme(nil)` on macOS
/// does not clear a previously pinned `NSWindow.appearance` back to system inheritance.
@MainActor
enum ThemeController {
    static func apply(theme: AppTheme) {
        let app = NSApplication.shared
        switch theme {
        case .system:
            app.appearance = nil
        case .light:
            app.appearance = NSAppearance(named: .aqua)
        case .dark:
            app.appearance = NSAppearance(named: .darkAqua)
        }

        for window in app.windows {
            window.appearance = nil
            window.contentView?.needsDisplay = true
        }
    }

    static func applyStoredTheme() {
        apply(theme: AppSettings.storedTheme)
    }
}

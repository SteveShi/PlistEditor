import SwiftUI
import AppKit

/// Standard Edit menu integrations (pasteboard + find) and the Operations menu
/// for structural plist editing. Driven by the frontmost window's `EditorActions`.
struct OperationsCommands: Commands {
    @FocusedValue(\.editorActions) private var actions

    var body: some Commands {
        CommandGroup(replacing: .pasteboard) {
            Button("menu.cut") {
                if shouldForwardToTextResponder {
                    NSApp.sendAction(#selector(NSText.cut(_:)), to: nil, from: nil)
                } else {
                    actions?.cut()
                }
            }
            .keyboardShortcut("x", modifiers: .command)

            Button("menu.copy") {
                if shouldForwardToTextResponder {
                    NSApp.sendAction(#selector(NSText.copy(_:)), to: nil, from: nil)
                } else {
                    actions?.copy()
                }
            }
            .keyboardShortcut("c", modifiers: .command)

            Button("menu.paste") {
                if shouldForwardToTextResponder {
                    NSApp.sendAction(#selector(NSText.paste(_:)), to: nil, from: nil)
                } else {
                    actions?.paste()
                }
            }
            .keyboardShortcut("v", modifiers: .command)
        }

        CommandGroup(after: .textEditing) {
            Divider()

            Button("menu.find") { actions?.toggleFind() }
                .keyboardShortcut("f", modifiers: .command)
                .disabled(actions == nil)

            Button("menu.findNext") { actions?.findNext() }
                .keyboardShortcut("g", modifiers: .command)
                .disabled(!(actions?.canNavigateMatches ?? false))

            Button("menu.findPrevious") { actions?.findPrevious() }
                .keyboardShortcut("g", modifiers: [.command, .shift])
                .disabled(!(actions?.canNavigateMatches ?? false))
        }

        CommandMenu("menu.operations") {
            Button("menu.newSibling") { actions?.addSibling() }
                .keyboardShortcut(.return, modifiers: .command)
                .disabled(actions == nil)

            Button("menu.newChild") { actions?.addChild() }
                .keyboardShortcut(.return, modifiers: [.command, .option])
                .disabled(!(actions?.canAddChild ?? false))

            Button("menu.duplicate") { actions?.duplicate() }
                .keyboardShortcut("d", modifiers: .command)
                .disabled(!(actions?.canEditSelection ?? false))

            Divider()

            Button("menu.sortKeys") { actions?.sortKeys() }
                .keyboardShortcut("s", modifiers: [.command, .control])
                .disabled(!(actions?.canSortKeys ?? false))

            Divider()

            Button("menu.delete") { actions?.delete() }
                .keyboardShortcut(.delete, modifiers: .command)
                .disabled(!(actions?.canDelete ?? false))
        }
    }

    @MainActor
    private var shouldForwardToTextResponder: Bool {
        actions == nil || NSApp.keyWindow?.firstResponder is NSTextView
    }
}

import SwiftUI

/// The bottom pane: the sync controls plus the editable source text view.
struct SourcePane: View {
    @ObservedObject var document: PlistDocument
    @ObservedObject private var settings = AppSettings.shared
    @Environment(\.undoManager) private var undoManager

    private var autoSync: Binding<Bool> {
        Binding(
            get: { document.autoSyncText },
            set: { newValue in
                document.autoSyncText = newValue
                if newValue { document.regenerateSourceText() }
            }
        )
    }

    private var errorPresented: Binding<Bool> {
        Binding(
            get: { document.syncError != nil },
            set: { presented in if !presented { document.syncError = nil } }
        )
    }

    var body: some View {
        VStack(spacing: 0) {
            syncBar
            Divider()
            SourceTextView(text: $document.sourceText, format: document.format) {
                document.isModified = true
            }
        }
        .alert("error.sync.title", isPresented: errorPresented, presenting: document.syncError) { _ in
            Button("action.ok", role: .cancel) {}
        } message: { message in
            Text(message)
        }
    }

    private var syncBar: some View {
        HStack(spacing: 12) {
            syncButton(titleKey: "sync.outline", systemImage: "arrow.up", helpKey: "sync.outline.help") {
                document.syncOutlineFromText(undoManager: undoManager)
            }

            Spacer()

            Toggle("sync.auto", isOn: autoSync)
                .toggleStyle(.checkbox)

            syncButton(titleKey: "sync.text", systemImage: "arrow.down", helpKey: "sync.text.help") {
                document.regenerateSourceText()
            }
            .disabled(document.autoSyncText)
        }
        .labelStyle(.titleAndIcon)
        .controlSize(.small)
        .padding(.horizontal, 12)
        .padding(.vertical, 6)
        .background(.bar)
    }

    @ViewBuilder
    private func syncButton(
        titleKey: LocalizedStringKey,
        systemImage: String,
        helpKey: LocalizedStringKey,
        action: @escaping () -> Void
    ) -> some View {
        let button = Button(action: action) {
            Label(titleKey, systemImage: systemImage)
        }
        .help(helpKey)

        if #available(macOS 26.0, *) {
            button.buttonStyle(.glass)
        } else {
            button
        }
    }
}

import SwiftUI

/// A single search hit: which node, and whether the key or value matched.
struct FindMatch: Equatable {
    enum Field { case key, value }
    let nodeID: PlistNode.ID
    let field: Field
}

/// The find/replace bar shown above the outline.
struct FindBar: View {
    @Binding var query: String
    @Binding var replacement: String
    let matchCount: Int
    let currentIndex: Int
    let onNext: () -> Void
    let onPrevious: () -> Void
    let onReplace: () -> Void
    let onReplaceAll: () -> Void
    let onClose: () -> Void

    @FocusState private var queryFocused: Bool

    var body: some View {
        barContent
            .controlSize(.small)
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(.bar)
            .onAppear { queryFocused = true }
            .onExitCommand(perform: onClose)
    }

    @ViewBuilder
    private var barContent: some View {
        if #available(macOS 26.0, *) {
            GlassEffectContainer(spacing: 8) {
                barControls
            }
        } else {
            barControls
        }
    }

    private var barControls: some View {
        HStack(spacing: 8) {
            fieldContainer {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
                TextField("find.placeholder", text: $query)
                    .textFieldStyle(.plain)
                    .focused($queryFocused)
                    .frame(minWidth: 120)
                    .onSubmit { onNext() }
                Text(verbatim: matchCount > 0 ? "\(currentIndex + 1)/\(matchCount)" : "0/0")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .monospacedDigit()
            }

            HStack(spacing: 2) {
                Button(action: onPrevious) {
                    Label("find.previous", systemImage: "chevron.up")
                        .labelStyle(.iconOnly)
                }
                .help("find.previous")
                .disabled(matchCount == 0)

                Button(action: onNext) {
                    Label("find.next", systemImage: "chevron.down")
                        .labelStyle(.iconOnly)
                }
                .help("find.next")
                .disabled(matchCount == 0)
            }

            Divider().frame(height: 16)

            fieldContainer {
                TextField("find.replacePlaceholder", text: $replacement)
                    .textFieldStyle(.plain)
                    .frame(minWidth: 120)
                    .onSubmit { onReplace() }
            }

            Button("find.replace", action: onReplace)
                .disabled(matchCount == 0)
            Button("find.replaceAll", action: onReplaceAll)
                .disabled(matchCount == 0)

            Spacer()

            Button(action: onClose) {
                Label("find.close", systemImage: "xmark.circle.fill")
                    .labelStyle(.iconOnly)
                    .foregroundStyle(.secondary)
            }
            .buttonStyle(.borderless)
            .help("find.close")
        }
    }

    @ViewBuilder
    private func fieldContainer<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        let field = HStack(spacing: 4, content: content)
            .padding(.horizontal, 8)
            .padding(.vertical, 4)

        if #available(macOS 26.0, *) {
            field.glassEffect(.regular, in: .capsule)
        } else {
            field.background(.quaternary, in: RoundedRectangle(cornerRadius: 6))
        }
    }
}

import SwiftUI
import AppKit

struct PreferenceBrowserView: View {
    @State private var locations: [PreferenceLocation] = PreferenceLocation.defaultLocations
    @State private var customLocations: [PreferenceLocation] = []
    @State private var selectedLocation: PreferenceLocation? = nil
    @State private var selectedFileIDs = Set<PreferenceFile.ID>()
    
    @State private var files: [PreferenceFile] = []
    @State private var isScanning = false
    @State private var searchQuery = ""
    @State private var sortOrder = [KeyPathComparator(\PreferenceFile.modificationDate, order: .reverse)]
    
    @ObservedObject private var settings = AppSettings.shared

    private var allLocations: [PreferenceLocation] {
        locations + customLocations
    }

    private var filteredFiles: [PreferenceFile] {
        let sorted = files.sorted(using: sortOrder)
        if searchQuery.isEmpty {
            return sorted
        }
        return sorted.filter { $0.name.localizedCaseInsensitiveContains(searchQuery) }
    }

    var body: some View {
        NavigationSplitView {
            List(allLocations, selection: $selectedLocation) { loc in
                NavigationLink(value: loc) {
                    if case .custom(let url) = loc.type {
                        Label(url.lastPathComponent, systemImage: icon(for: loc.type))
                    } else {
                        Label(LocalizedStringKey(loc.displayNameKey), systemImage: icon(for: loc.type))
                    }
                }
                .contextMenu {
                    if case .custom = loc.type {
                        Button("browser.removeFolder", role: .destructive) {
                            removeCustomFolder(loc)
                        }
                    }
                }
            }
            .safeAreaInset(edge: .bottom, spacing: 0) {
                VStack(spacing: 0) {
                    Divider()
                    Button(action: addCustomFolder) {
                        Label("browser.addFolder", systemImage: "plus")
                            .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .buttonStyle(.borderless)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                }
                .background(.bar)
            }
            .navigationTitle("browser.title")
        } detail: {
            if let loc = selectedLocation {
                VStack(spacing: 0) {
                    if isScanning {
                        Spacer()
                        ProgressView()
                            .padding()
                        Spacer()
                    } else if files.isEmpty {
                        ContentUnavailableView {
                            Label("browser.empty.files", systemImage: "doc.text.magnifyingglass")
                        } description: {
                            Text("browser.empty.files.desc")
                        }
                    } else {
                        Table(filteredFiles, selection: $selectedFileIDs, sortOrder: $sortOrder) {
                            TableColumn("browser.column.name", value: \.name) { file in
                                Text(file.name)
                                    .font(settings.browserFont.swiftUIFont)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            TableColumn("browser.column.date", value: \.modificationDate) { file in
                                Text(file.modificationDate, format: .dateTime.year().month().day().hour().minute())
                                    .foregroundStyle(.secondary)
                                    .font(settings.browserFont.swiftUIFont)
                                    .monospacedDigit()
                                    .frame(maxWidth: .infinity, alignment: .leading)
                            }
                            TableColumn("browser.column.size", value: \.size) { file in
                                Text(ByteCountFormatter.string(fromByteCount: file.size, countStyle: .binary))
                                    .foregroundStyle(.secondary)
                                    .font(settings.browserFont.swiftUIFont)
                                    .monospacedDigit()
                                    .frame(maxWidth: .infinity, alignment: .trailing)
                            }
                        }
                        .contextMenu(forSelectionType: PreferenceFile.ID.self) { ids in
                            let targets = filesMatching(ids)
                            if !targets.isEmpty {
                                Button("browser.open") {
                                    for file in targets { open(file: file) }
                                }
                                Button("browser.revealInFinder") {
                                    NSWorkspace.shared.activateFileViewerSelecting(targets.map(\.url))
                                }
                            }
                        } primaryAction: { ids in
                            for file in filesMatching(ids) {
                                open(file: file)
                            }
                        }
                        .onKeyPress(.return) {
                            guard !(NSApp.keyWindow?.firstResponder is NSTextView),
                                  !selectedFileIDs.isEmpty else { return .ignored }
                            for file in filesMatching(selectedFileIDs) {
                                open(file: file)
                            }
                            return .handled
                        }
                        .environment(\.defaultMinListRowHeight, 24)
                    }
                }
                .searchable(text: $searchQuery, prompt: "browser.search")
                .navigationTitle(title(for: loc))
                .task(id: loc) {
                    selectedFileIDs.removeAll()
                    await scan(location: loc)
                }
                .onChange(of: settings.browsingExtensions) {
                    Task {
                        await scan(location: loc)
                    }
                }
            } else {
                ContentUnavailableView("browser.empty", systemImage: "folder")
            }
        }
        .frame(minWidth: 800, minHeight: 500)
        .onAppear {
            loadCustomFolders()
            if selectedLocation == nil {
                selectedLocation = locations.first
            }
        }
    }

    private func icon(for type: PreferenceLocationType) -> String {
        switch type {
        case .user: return "person.crop.circle"
        case .system: return "cpu"
        case .containers: return "shippingbox"
        case .groups: return "person.3"
        case .custom: return "folder"
        }
    }

    private func title(for loc: PreferenceLocation) -> String {
        if case .custom(let url) = loc.type {
            return url.lastPathComponent
        }
        return NSLocalizedString(loc.displayNameKey, comment: "")
    }

    private func scan(location: PreferenceLocation) async {
        isScanning = true
        files = await PreferenceScanner.scan(location: location, extensions: settings.browsingExtensions)
        isScanning = false
    }

    private func filesMatching(_ ids: Set<PreferenceFile.ID>) -> [PreferenceFile] {
        filteredFiles.filter { ids.contains($0.id) }
    }

    private func loadCustomFolders() {
        let paths = settings.browsingCustomFolders
        customLocations = paths.map { path in
            let url = URL(fileURLWithPath: path)
            return PreferenceLocation(id: path, type: .custom(url), displayNameKey: "", url: url)
        }
    }

    private func persistCustomFolders() {
        settings.browsingCustomFolders = customLocations.map { $0.url.path }
    }

    private func removeCustomFolder(_ loc: PreferenceLocation) {
        customLocations.removeAll { $0.id == loc.id }
        if selectedLocation?.id == loc.id {
            selectedLocation = locations.first
        }
        persistCustomFolders()
    }

    private func addCustomFolder() {
        let panel = NSOpenPanel()
        panel.canChooseFiles = false
        panel.canChooseDirectories = true
        panel.allowsMultipleSelection = false
        panel.prompt = NSLocalizedString("settings.choose", comment: "")
        
        if panel.runModal() == .OK, let url = panel.url {
            if let existing = customLocations.first(where: { $0.url.path == url.path }) {
                selectedLocation = existing
                return
            }
            let loc = PreferenceLocation(
                id: url.path,
                type: .custom(url),
                displayNameKey: "",
                url: url
            )
            customLocations.append(loc)
            persistCustomFolders()
            selectedLocation = loc
        }
    }

    private func open(file: PreferenceFile) {
        NSDocumentController.shared.openDocument(withContentsOf: file.url, display: true) { _, _, _ in
            // Done
        }
    }
}

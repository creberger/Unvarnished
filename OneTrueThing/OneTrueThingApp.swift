import SwiftUI

@main
struct OneTrueThingApp: App {
    @State private var library = Library()
    @State private var path: [Route] = []
    #if os(macOS)
    @State private var showingHelp = false
    #endif

    var body: some Scene {
        #if os(macOS)
        // One window, not a group: there's a single game, and closing the window quits the app.
        Window("Unvarnished", id: "main") {
            RootView(library: library, path: $path)
                .frame(minWidth: 940, minHeight: 640)
                .sheet(isPresented: $showingHelp) { HelpView() }
        }
        .defaultSize(width: 1240, height: 860)
        .windowResizability(.contentMinSize)
        .commands {
            CommandMenu("Go") {
                Button("Back") { path.removeLast() }
                    .keyboardShortcut("[")
                    .disabled(path.isEmpty)
                Button("Home") { path = [] }
                    .keyboardShortcut("h", modifiers: [.command, .shift])
                    .disabled(path.isEmpty)
                Button("Your Collection") { path = [.collection] }
                    .keyboardShortcut("l")
                Divider()
                Button("Next Painting", action: playNext)
                    .keyboardShortcut("n")
            }
            CommandGroup(replacing: .help) {
                Button("How to Play") { showingHelp = true }
                    .keyboardShortcut("?")
            }
        }
        #else
        WindowGroup {
            RootView(library: library, path: $path)
        }
        #endif
    }

    #if os(macOS)
    /// Starts another painting from the chosen category, or opens the collection once it's complete.
    private func playNext() {
        var current: Painting?
        if case .play(let id)? = path.last { current = library.painting(id) }
        path = library.next(after: current).map { [.play($0.id)] } ?? [.collection]
    }
    #endif
}

enum Route: Hashable {
    case play(String)
    case collection
    case collected(String)
}

struct RootView: View {
    let library: Library
    @Binding var path: [Route]

    var body: some View {
        NavigationStack(path: $path) {
            HomeView(library: library, path: $path)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .play(let id):
                        if let painting = library.painting(id) {
                            QuizScreen(painting: painting, library: library) {
                                // Swap this game for the next painting rather than stacking games up.
                                if let next = library.next(after: painting) {
                                    path = [.play(next.id)]
                                } else {
                                    path = [.collection]
                                }
                            }
                            .id(id)
                        }
                    case .collection:
                        CollectionView(library: library)
                    case .collected(let id):
                        if let painting = library.painting(id) {
                            CollectionDetailView(painting: painting, library: library)
                        }
                    }
                }
        }
        .font(Theme.body)
        .tint(Theme.ultramarine)
    }
}

#if os(macOS)
/// Opened from the Help menu.
private struct HelpView: View {
    @Environment(\.dismiss) private var dismiss

    private let keys = [("A, B, C", "Pick a statement"), ("Return", "Look closer, or next painting"),
                        ("R", "Try the painting again"), ("⌘N", "Next painting"),
                        ("⌘L", "Your collection"), ("⇧⌘H", "Home")]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("How to Play")
                .font(Theme.display(28))
            Text("Each painting zooms into five details. For each one, find the only true statement of the three. Get all five right on the first try and the painting joins your collection.")
                .fixedSize(horizontal: false, vertical: true)
            Grid(alignment: .leading, horizontalSpacing: 20, verticalSpacing: 8) {
                ForEach(keys, id: \.0) { key, action in
                    GridRow {
                        Text(key).font(Theme.mono(13, weight: .medium))
                        Text(action).foregroundStyle(Theme.muted)
                    }
                }
            }
            Button("Done") { dismiss() }
                .buttonStyle(PrimaryButton())
                .keyboardShortcut(.defaultAction)
        }
        .font(Theme.body)
        .padding(28)
        .frame(width: 440)
        .background(Theme.wall)
        .foregroundStyle(Theme.ink)
    }
}
#endif

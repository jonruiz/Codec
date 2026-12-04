import SwiftUI

@main struct CodecApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .commands {
            ScreenCommands()
        }
    }
}

/// Keyboard shortcuts for the screen switcher (⌘K, ⌘1–⌘9).
struct ScreenCommands: Commands {
    @FocusedBinding(\.selectedScreen) private var selection
    @FocusedBinding(\.isSwitcherPresented) private var isPresented

    var body: some Commands {
        CommandMenu("Screens") {
            Button("Switch Screen…") { isPresented = true }
                .keyboardShortcut("k")
            Divider()
            ForEach(Array(AppScreen.allCases.prefix(9).enumerated()), id: \.element) { index, screen in
                Button(String(localized: screen.displayName)) { selection = screen }
                    .keyboardShortcut(KeyEquivalent(Character("\(index + 1)")))
            }
        }
    }
}

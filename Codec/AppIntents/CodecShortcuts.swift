import AppIntents

struct CodecShortcuts: AppShortcutsProvider {
    static var appShortcuts: [AppShortcut] {
        AppShortcut(
            intent: OpenScreenIntent(),
            phrases: [
                "Open \(\.$screen) in \(.applicationName)",
                "Show \(\.$screen) in \(.applicationName)",
                "Show the \(\.$screen) in \(.applicationName)",
                "Open \(.applicationName) to \(\.$screen)",
            ],
            shortTitle: "Open Screen",
            systemImageName: "square.grid.2x2"
        )
    }
}

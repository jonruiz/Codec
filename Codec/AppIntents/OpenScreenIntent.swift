import AppIntents

/// Opens Codec on a screen. SwiftUI delivers it to a scene via `onAppIntentExecution` in `ContentView`.
struct OpenScreenIntent: AppIntent, TargetContentProvidingIntent {
    static let title: LocalizedStringResource = "Open Screen"
    static let description = IntentDescription("Opens a reference screen in Codec.")
    static var supportedModes: IntentModes { .foreground }

    @Parameter(title: "Screen")
    var screen: AppScreen

    static var parameterSummary: some ParameterSummary {
        Summary("Open \(\.$screen)")
    }

    init() {}

    init(screen: AppScreen) {
        self.screen = screen
    }

    func perform() async throws -> some IntentResult {
        .result()
    }
}

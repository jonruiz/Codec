import AppIntents
import SwiftUI

struct ContentView: View {
    @SceneStorage("selectedScreen") private var selection: AppScreen = .ipa
    @State private var isSwitcherPresented = false
    @State private var switcherState = SwitcherState()

    var body: some View {
        ZStack(alignment: SwitcherLayout.alignment) {
            selection.content
                .id(selection)

            if isSwitcherPresented {
                Color.black.opacity(0.2)
                    .ignoresSafeArea()
                    .onTapGesture { isSwitcherPresented = false }
                    .accessibilityHidden(true)
            }

            // Stays inside the safe area so it never sits over the home indicator.
            ScreenSwitcher(selection: $selection, isPresented: $isSwitcherPresented)
                .padding(SwitcherLayout.inset)
        }
        .environment(switcherState)
        .focusedSceneValue(\.selectedScreen, $selection)
        .focusedSceneValue(\.isSwitcherPresented, $isSwitcherPresented)
        .onChange(of: selection) { switcherState.isCompact = false }
        .onOpenURL { url in
            if let screen = AppScreen(url: url) { show(screen) }
        }
        .onAppIntentExecution(OpenScreenIntent.self) { intent in
            show(intent.screen)
        }
    }

    /// Every external request to open a screen (URL or App Intent) lands here.
    private func show(_ screen: AppScreen) {
        selection = screen
        isSwitcherPresented = false
    }
}

#Preview {
    ContentView()
}

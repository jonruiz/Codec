import SwiftUI

/// Shared state that lets the scrolling content tell the switcher to shrink.
@Observable
final class SwitcherState {
    var isCompact = false
}

extension FocusedValues {
    @Entry var selectedScreen: Binding<AppScreen>?
    @Entry var isSwitcherPresented: Binding<Bool>?
}

/// Corner placement and inset for the floating switcher; change here to move it.
enum SwitcherLayout {
    static let alignment: Alignment = .bottomTrailing
    static let inset: CGFloat = 16
    static let pillHeight: CGFloat = 48
    static let panelWidth: CGFloat = 380
}

extension View {
    /// Lets the last content scroll clear of the switcher and reports scroll
    /// direction so the switcher can shrink while reading.
    func switcherClearance() -> some View {
        modifier(SwitcherClearance())
    }
}

private struct SwitcherClearance: ViewModifier {
    @Environment(SwitcherState.self) private var state

    func body(content: Content) -> some View {
        content
            .contentMargins(
                .bottom,
                SwitcherLayout.pillHeight + SwitcherLayout.inset,
                for: .scrollContent
            )
            .onScrollGeometryChange(for: CGFloat.self) { geometry in
                geometry.contentOffset.y + geometry.contentInsets.top
            } action: { old, new in
                if new <= 8 {
                    state.isCompact = false
                } else if new - old > 2 {
                    state.isCompact = true
                } else if old - new > 2 {
                    state.isCompact = false
                }
            }
    }
}

struct ScreenSwitcher: View {
    @Binding var selection: AppScreen
    @Binding var isPresented: Bool

    @Environment(SwitcherState.self) private var state
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Namespace private var namespace
    @State private var query = ""
    @FocusState private var searchFocused: Bool

    private let glassID = "switcher"

    var body: some View {
        GlassEffectContainer(spacing: 20) {
            if isPresented {
                panel
            } else {
                pill
            }
        }
        .animation(reduceMotion ? nil : .smooth(duration: 0.35), value: isPresented)
        .animation(reduceMotion ? nil : .smooth, value: state.isCompact)
    }

    // MARK: Pill

    private var pill: some View {
        Button {
            query = ""
            isPresented = true
            searchFocused = true
        } label: {
            HStack(spacing: 8) {
                Image(systemName: selection.systemImage)
                if !state.isCompact {
                    Text(selection.displayName)
                        .lineLimit(1)
                }
            }
            .font(.system(.headline, design: .serif))
            .padding(.horizontal, 16)
            .frame(minWidth: SwitcherLayout.pillHeight, minHeight: SwitcherLayout.pillHeight)
        }
        .buttonStyle(.plain)
        .glassEffect(.regular.interactive(), in: .capsule)
        .glassEffectID(glassID, in: namespace)
        .accessibilityLabel("Switch screen")
        .accessibilityValue(Text(selection.displayName))
    }

    // MARK: Panel

    private var results: [AppScreen] { AppScreen.matching(query) }

    private var panel: some View {
        VStack(spacing: 0) {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 4) {
                    if results.isEmpty {
                        Text("No matching screens")
                            .foregroundStyle(.secondary)
                            .padding()
                    }
                    ForEach(AppScreenGroup.allCases, id: \.self) { group in
                        let screens = results.filter { $0.group == group }
                        if !screens.isEmpty {
                            Text(group.title)
                                .font(.caption.smallCaps())
                                .foregroundStyle(.secondary)
                                .padding(.horizontal, 12)
                                .padding(.top, 8)
                                .accessibilityAddTraits(.isHeader)
                            ForEach(screens) { screen in
                                row(screen)
                            }
                        }
                    }
                }
                .padding(8)
            }
            .scrollBounceBehavior(.basedOnSize)

            Divider()

            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(.secondary)
                TextField("Search screens", text: $query)
                    .focused($searchFocused)
                    .submitLabel(.go)
                    .onSubmit {
                        if let first = results.first { choose(first) }
                    }
                    .onKeyPress(.escape) {
                        dismiss()
                        return .handled
                    }
            }
            .padding(14)
        }
        .frame(maxWidth: SwitcherLayout.panelWidth)
        .frame(maxHeight: 420)
        .glassEffect(.regular, in: .rect(cornerRadius: 28))
        .glassEffectID(glassID, in: namespace)
        .accessibilityAddTraits(.isModal)
        .accessibilityAction(.escape) { dismiss() }
        .onAppear { searchFocused = true }
    }

    private func row(_ screen: AppScreen) -> some View {
        Button {
            choose(screen)
        } label: {
            HStack {
                Label(screen.displayName, systemImage: screen.systemImage)
                Spacer()
                if screen == selection {
                    Image(systemName: "checkmark")
                        .foregroundStyle(.tint)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(screen == selection ? .isSelected : [])
    }

    private func choose(_ screen: AppScreen) {
        selection = screen
        dismiss()
    }

    private func dismiss() {
        searchFocused = false
        isPresented = false
    }
}

/// Hosts the switcher over the chart so the glass has real content behind it.
private struct SwitcherPreview: View {
    @State private var selection: AppScreen = .ipa
    @State private var isPresented: Bool
    @State private var state = SwitcherState()

    init(isPresented: Bool) {
        _isPresented = State(initialValue: isPresented)
    }

    var body: some View {
        ZStack(alignment: SwitcherLayout.alignment) {
            selection.content
            ScreenSwitcher(selection: $selection, isPresented: $isPresented)
                .padding(SwitcherLayout.inset)
        }
        .environment(state)
    }
}

#Preview("Panel") {
    SwitcherPreview(isPresented: true)
}

#Preview("Pill") {
    SwitcherPreview(isPresented: false)
}

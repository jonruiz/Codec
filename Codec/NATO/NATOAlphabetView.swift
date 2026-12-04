import SwiftUI

struct NATOAlphabetView: View {
    @State private var text: String
    /// Width of the scroll container; drives the column count so it works in
    /// any window size.
    @State private var containerWidth: CGFloat = 0

    private let wideThreshold: CGFloat = 700

    init(text: String = "") {
        _text = State(initialValue: text)
    }

    private var columnCount: Int { containerWidth >= wideThreshold ? 7 : 4 }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                field
                if text.isEmpty {
                    section("Alphabet", tint: .accentColor, items: Self.items(for: NATOCodeWord.letters))
                    section("Numbers", tint: .manuscriptGold, items: Self.items(for: NATOCodeWord.digits))
                } else {
                    section("Spelling", tint: .accentColor, items: SpelledItem.spell(text))
                }
            }
            .padding()
            .frame(maxWidth: 1100)
            .frame(maxWidth: .infinity)
        }
        .scrollDismissesKeyboard(.interactively)
        .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { containerWidth = $0 }
        .switcherClearance()
        .scrollEdgeEffectStyle(.soft, for: .top)
        .scrollEdgeEffectStyle(.soft, for: .bottom)
        .manuscriptBackground()
    }

    private var field: some View {
        HStack {
            TextField("Type to spell…", text: $text)
                .font(.system(.title3, design: .serif))
                .foregroundStyle(Color.manuscriptInk)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
            if !text.isEmpty {
                Button("Clear", systemImage: "xmark.circle.fill") { text = "" }
                    .labelStyle(.iconOnly)
                    .foregroundStyle(Color.manuscriptInk.opacity(0.5))
            }
        }
        .padding(12)
        .background(Color.manuscriptPaperLight.opacity(0.7), in: RoundedRectangle(cornerRadius: 4))
        .overlay {
            RoundedRectangle(cornerRadius: 4)
                .strokeBorder(Color.manuscriptInk.opacity(0.5), lineWidth: 1)
        }
    }

    private static func items(for words: [NATOCodeWord]) -> [SpelledItem] {
        words.enumerated().map { SpelledItem(id: $0.offset, content: .code($0.element)) }
    }

    private func section(_ title: LocalizedStringKey, tint: Color, items: [SpelledItem]) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(.headline, design: .serif).smallCaps())
                    .tracking(1.5)
                    .foregroundStyle(tint)
                    .accessibilityAddTraits(.isHeader)
                Rectangle()
                    .fill(tint.opacity(0.5))
                    .frame(height: 1)
            }
            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: columnCount),
                spacing: 8
            ) {
                ForEach(items) { item in
                    NATOTileView(item: item.content)
                }
            }
        }
    }
}

#Preview("Portrait") {
    NATOAlphabetView()
        .environment(SwitcherState())
}

#Preview("Landscape", traits: .landscapeLeft) {
    NATOAlphabetView()
        .environment(SwitcherState())
}

#Preview("Typed") {
    NATOAlphabetView(text: "Roger that, 10-4!")
        .environment(SwitcherState())
}

import SwiftUI

struct NATOTileView: View {
    let item: SpelledItem.Content

    var body: some View {
        switch item {
        case .code(let code): codeTile(code)
        case .space: auxiliaryTile("space")
        case .other(let character): auxiliaryTile(String(character))
        }
    }

    private func codeTile(_ code: NATOCodeWord) -> some View {
        let tint = code.kind.tint
        return VStack(spacing: 4) {
            Text(String(code.character))
                .font(.system(.title, design: .serif))
                .fontWeight(.semibold)
                .foregroundStyle(tint)
            // Digits keep the word plain; the colored numeral above is the accent.
            Text(code.kind == .digit ? AttributedString(code.word) : rubricated(code.word, tint: tint))
                .font(.system(.body, design: .serif))
                .foregroundStyle(Color.manuscriptInk)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
            Text(code.pronunciation)
                .font(.system(.caption2, design: .serif))
                // Muted so the code word stands out.
                .foregroundStyle(Color.manuscriptInk.opacity(0.65))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .tile(tint: tint)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(String(code.character)), \(code.word)")
    }

    private func auxiliaryTile(_ text: String) -> some View {
        Text(text)
            .font(.system(.footnote, design: .serif).italic())
            .foregroundStyle(Color.manuscriptInk.opacity(0.65))
            .tile(tint: Color.manuscriptInk.opacity(0.5))
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(text)
    }

    /// The word with a bold, tinted first letter, like a rubricated initial.
    private func rubricated(_ word: String, tint: Color) -> AttributedString {
        var text = AttributedString(word)
        if let first = text.characters.indices.first {
            let range = first..<text.characters.index(after: first)
            text[range].foregroundColor = tint
            text[range].font = .system(.title3, design: .serif).weight(.bold)
        }
        return text
    }
}

private extension View {
    /// Double-ruled manuscript cell, matching `IPATileView`.
    func tile(tint: Color) -> some View {
        frame(maxWidth: .infinity, minHeight: 88)
            .padding(.vertical, 8)
            .padding(.horizontal, 4)
            .background(Color.manuscriptPaperLight.opacity(0.7), in: RoundedRectangle(cornerRadius: 4))
            .overlay {
                RoundedRectangle(cornerRadius: 4)
                    .strokeBorder(tint.opacity(0.7), lineWidth: 1)
                RoundedRectangle(cornerRadius: 2)
                    .strokeBorder(tint.opacity(0.25), lineWidth: 0.5)
                    .padding(3)
            }
    }
}

#Preview {
    HStack {
        NATOTileView(item: .code(NATOCodeWord.letters[0]))
        NATOTileView(item: .code(NATOCodeWord.letters[1]))
        NATOTileView(item: .space)
    }
    .padding()
}

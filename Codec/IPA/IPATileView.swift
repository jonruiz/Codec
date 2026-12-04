import SwiftUI

struct IPATileView: View {
    let item: IPASymbol
    let tint: Color

    var body: some View {
        VStack(spacing: 4) {
            Text(item.symbol)
                .font(.system(.title, design: .serif))
                .fontWeight(.semibold)
                .foregroundStyle(tint)
                .lineLimit(1)
                .minimumScaleFactor(0.6)
            Text(exampleWord)
                .font(.system(.footnote, design: .serif))
                // Muted so the tinted highlight stands out by contrast.
                .foregroundStyle(Color.manuscriptInk.opacity(0.65))
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, minHeight: 64)
        .padding(.vertical, 8)
        .padding(.horizontal, 4)
        .background(Color.manuscriptPaperLight.opacity(0.7), in: RoundedRectangle(cornerRadius: 4))
        .overlay {
            // Double-ruled frame, like a ruled manuscript cell.
            RoundedRectangle(cornerRadius: 4)
                .strokeBorder(tint.opacity(0.7), lineWidth: 1)
            RoundedRectangle(cornerRadius: 2)
                .strokeBorder(tint.opacity(0.25), lineWidth: 0.5)
                .padding(3)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(item.symbol), as in \(item.word)")
    }

    /// The example word with the sound's letters larger, heavier, and tinted,
    /// like a rubricated initial in a manuscript.
    private var exampleWord: AttributedString {
        var text = AttributedString(item.word)
        if let range = text.range(of: item.highlight) {
            text[range].foregroundColor = tint
            text[range].font = .system(.subheadline, design: .serif).weight(.bold)
        }
        return text
    }
}

#Preview {
    IPATileView(item: .init(symbol: "ʃ", word: "ship", highlight: "sh"), tint: .manuscriptRed)
        .frame(width: 90)
        .padding()
}

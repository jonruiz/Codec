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
                .font(.footnote)
                .foregroundStyle(.primary)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
        }
        .frame(maxWidth: .infinity, minHeight: 64)
        .padding(.vertical, 8)
        .padding(.horizontal, 4)
        .background(tint.opacity(0.12), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 12, style: .continuous)
                .strokeBorder(tint.opacity(0.35), lineWidth: 1)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(item.symbol), as in \(item.word)")
    }

    /// The example word with the sound's letters bold and tinted.
    private var exampleWord: AttributedString {
        var text = AttributedString(item.word)
        if let range = text.range(of: item.highlight) {
            text[range].foregroundColor = tint
            text[range].font = .footnote.bold()
        }
        return text
    }
}

#Preview {
    IPATileView(item: .init(symbol: "ʃ", word: "ship", highlight: "sh"), tint: .orange)
        .frame(width: 90)
        .padding()
}

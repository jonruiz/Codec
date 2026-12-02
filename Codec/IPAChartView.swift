import SwiftUI

struct IPAChartView: View {
    /// Width of the scroll container; drives the wide/narrow layout so it
    /// works in any window size (split view, Stage Manager, foldables).
    @State private var containerWidth: CGFloat = 0

    private let wideThreshold: CGFloat = 700

    private var isWide: Bool { containerWidth >= wideThreshold }

    var body: some View {
        NavigationStack {
            ScrollView {
                content
                    .padding()
                    .frame(maxWidth: 1100)
                    .frame(maxWidth: .infinity)
            }
            .onGeometryChange(for: CGFloat.self) { $0.size.width } action: { containerWidth = $0 }
            .background(
                LinearGradient(
                    colors: [.manuscriptPaperLight, .manuscriptPaperDark],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
            )
            .navigationTitle("IPA Chart")
            .toolbarBackground(.hidden, for: .navigationBar)
        }
        // Parchment and ink only read correctly as light; keep them fixed.
        .preferredColorScheme(.light)
        .tint(.manuscriptRed)
    }

    @ViewBuilder
    private var content: some View {
        VStack(alignment: .leading, spacing: 24) {
            if isWide {
                HStack(alignment: .top, spacing: 24) {
                    section(.monophthongs, columns: 4)
                    section(.diphthongs, columns: 3)
                }
                section(.consonants, columns: 8)
            } else {
                section(.monophthongs, columns: 4)
                section(.diphthongs, columns: 3)
                section(.consonants, columns: 4)
            }
        }
    }

    private func section(_ category: IPACategory, columns: Int) -> some View {
        VStack(alignment: .leading, spacing: 10) {
            VStack(alignment: .leading, spacing: 4) {
                Text(category.title)
                    .font(.system(.headline, design: .serif).smallCaps())
                    .tracking(1.5)
                    .foregroundStyle(category.tint)
                    .accessibilityAddTraits(.isHeader)
                Rectangle()
                    .fill(category.tint.opacity(0.5))
                    .frame(height: 1)
            }
            LazyVGrid(
                columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: columns),
                spacing: 8
            ) {
                ForEach(category.symbols) { item in
                    IPATileView(item: item, tint: category.tint)
                }
            }
        }
        .frame(maxWidth: .infinity, alignment: .topLeading)
    }
}

#Preview("Portrait") {
    IPAChartView()
}

#Preview("Landscape", traits: .landscapeLeft) {
    IPAChartView()
}

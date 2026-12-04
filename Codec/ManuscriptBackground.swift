import SwiftUI

extension View {
    /// The manuscript paper gradient behind a screen, with the red accent tint.
    func manuscriptBackground() -> some View {
        background(
            LinearGradient(
                colors: [.manuscriptPaperLight, .manuscriptPaperDark],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
        .tint(.manuscriptRed)
    }
}

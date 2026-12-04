import SwiftUI

extension View {
    /// The manuscript paper gradient behind a screen. The accent color is the
    /// app-wide one, so screens don't set their own tint.
    func manuscriptBackground() -> some View {
        background(
            LinearGradient(
                colors: [.manuscriptPaperLight, .manuscriptPaperDark],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}

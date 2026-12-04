import SwiftUI

/// Sections used to group screens in the switcher panel.
enum AppScreenGroup: String, CaseIterable {
    case reference

    var title: LocalizedStringResource {
        switch self {
        case .reference: "Reference"
        }
    }
}

/// The registry of top-level, peer screens. Adding a screen means adding a case here.
///
/// Raw values are persisted IDs used by App Intents, URLs and saved shortcuts.
/// Never change a raw value; rename the case instead.
nonisolated enum AppScreen: String, CaseIterable, Identifiable, Sendable {
    case ipa = "ipa"
    case nato = "nato"
}

nonisolated extension AppScreen {
    var id: Self { self }

    /// The name shown in the switcher and elsewhere in the UI.
    var displayName: LocalizedStringResource {
        switch self {
        case .ipa: "IPA Pronunciation"
        case .nato: "NATO Alphabet"
        }
    }
}

nonisolated extension AppScreen {
    var systemImage: String {
        switch self {
        case .ipa: "character.phonetic"
        case .nato: "textformat.abc"
        }
    }

    var group: AppScreenGroup {
        switch self {
        case .ipa, .nato: .reference
        }
    }

    /// Extra search terms beyond the display name.
    var keywords: [String] {
        switch self {
        case .ipa: ["phonetic", "international phonetic alphabet", "vowels", "consonants", "pronunciation"]
        case .nato: ["phonetic alphabet", "spelling alphabet", "icao", "radio", "alfa bravo"]
        }
    }

    @MainActor @ViewBuilder
    var content: some View {
        switch self {
        case .ipa: IPAChartView()
        case .nato: NATOAlphabetView()
        }
    }

    /// Screens whose display name or keywords match `query`, ignoring case and diacritics.
    static func matching(_ query: String) -> [AppScreen] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return allCases }
        return allCases.filter { screen in
            let haystacks = [String(localized: screen.displayName)] + screen.keywords
            return haystacks.contains {
                $0.range(of: trimmed, options: [.caseInsensitive, .diacriticInsensitive]) != nil
            }
        }
    }
}

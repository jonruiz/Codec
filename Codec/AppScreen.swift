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
enum AppScreen: String, CaseIterable, Identifiable {
    case ipaChart

    var id: Self { self }

    var title: LocalizedStringResource {
        switch self {
        case .ipaChart: "IPA Chart"
        }
    }

    var systemImage: String {
        switch self {
        case .ipaChart: "character.phonetic"
        }
    }

    var group: AppScreenGroup {
        switch self {
        case .ipaChart: .reference
        }
    }

    /// Extra search terms beyond the title.
    var keywords: [String] {
        switch self {
        case .ipaChart: ["phonetic", "international phonetic alphabet", "vowels", "consonants", "pronunciation"]
        }
    }

    @ViewBuilder
    var content: some View {
        switch self {
        case .ipaChart: IPAChartView()
        }
    }

    /// Screens whose title or keywords match `query`, ignoring case and diacritics.
    static func matching(_ query: String) -> [AppScreen] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return allCases }
        return allCases.filter { screen in
            let haystacks = [String(localized: screen.title)] + screen.keywords
            return haystacks.contains {
                $0.range(of: trimmed, options: [.caseInsensitive, .diacriticInsensitive]) != nil
            }
        }
    }
}

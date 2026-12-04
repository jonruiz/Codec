import SwiftUI

/// A letter or digit with its NATO/ICAO code word.
struct NATOCodeWord: Identifiable, Hashable {
    enum Kind {
        case vowel
        case consonant
        case digit

        var tint: Color {
            switch self {
            case .vowel: .manuscriptRed
            case .consonant: .manuscriptBlue
            case .digit: .manuscriptGold
            }
        }
    }

    let character: Character
    let word: String
    /// ICAO stress guide, with the stressed syllable in capitals.
    let pronunciation: String
    let kind: Kind

    var id: Character { character }

    static let letters: [NATOCodeWord] = [
        .init(character: "A", word: "Alfa", pronunciation: "AL-fah", kind: .vowel),
        .init(character: "B", word: "Bravo", pronunciation: "BRAH-voh", kind: .consonant),
        .init(character: "C", word: "Charlie", pronunciation: "CHAR-lee", kind: .consonant),
        .init(character: "D", word: "Delta", pronunciation: "DELL-tah", kind: .consonant),
        .init(character: "E", word: "Echo", pronunciation: "ECK-oh", kind: .vowel),
        .init(character: "F", word: "Foxtrot", pronunciation: "FOKS-trot", kind: .consonant),
        .init(character: "G", word: "Golf", pronunciation: "GOLF", kind: .consonant),
        .init(character: "H", word: "Hotel", pronunciation: "hoh-TELL", kind: .consonant),
        .init(character: "I", word: "India", pronunciation: "IN-dee-ah", kind: .vowel),
        .init(character: "J", word: "Juliett", pronunciation: "JEW-lee-ETT", kind: .consonant),
        .init(character: "K", word: "Kilo", pronunciation: "KEY-loh", kind: .consonant),
        .init(character: "L", word: "Lima", pronunciation: "LEE-mah", kind: .consonant),
        .init(character: "M", word: "Mike", pronunciation: "MIKE", kind: .consonant),
        .init(character: "N", word: "November", pronunciation: "no-VEM-ber", kind: .consonant),
        .init(character: "O", word: "Oscar", pronunciation: "OSS-cah", kind: .vowel),
        .init(character: "P", word: "Papa", pronunciation: "pah-PAH", kind: .consonant),
        .init(character: "Q", word: "Quebec", pronunciation: "keh-BECK", kind: .consonant),
        .init(character: "R", word: "Romeo", pronunciation: "ROW-me-oh", kind: .consonant),
        .init(character: "S", word: "Sierra", pronunciation: "see-AIR-rah", kind: .consonant),
        .init(character: "T", word: "Tango", pronunciation: "TANG-go", kind: .consonant),
        .init(character: "U", word: "Uniform", pronunciation: "YOU-nee-form", kind: .vowel),
        .init(character: "V", word: "Victor", pronunciation: "VIK-tah", kind: .consonant),
        .init(character: "W", word: "Whiskey", pronunciation: "WISS-key", kind: .consonant),
        .init(character: "X", word: "X-ray", pronunciation: "ECKS-RAY", kind: .consonant),
        .init(character: "Y", word: "Yankee", pronunciation: "YANG-key", kind: .consonant),
        .init(character: "Z", word: "Zulu", pronunciation: "ZOO-loo", kind: .consonant),
    ]

    static let digits: [NATOCodeWord] = [
        .init(character: "0", word: "Zero", pronunciation: "ZEE-ro", kind: .digit),
        .init(character: "1", word: "One", pronunciation: "WUN", kind: .digit),
        .init(character: "2", word: "Two", pronunciation: "TOO", kind: .digit),
        .init(character: "3", word: "Tree", pronunciation: "TREE", kind: .digit),
        .init(character: "4", word: "Four", pronunciation: "FOW-er", kind: .digit),
        .init(character: "5", word: "Fife", pronunciation: "FIFE", kind: .digit),
        .init(character: "6", word: "Six", pronunciation: "SIX", kind: .digit),
        .init(character: "7", word: "Seven", pronunciation: "SEV-en", kind: .digit),
        .init(character: "8", word: "Eight", pronunciation: "AIT", kind: .digit),
        .init(character: "9", word: "Niner", pronunciation: "NIN-er", kind: .digit),
    ]

    private static let table: [Character: NATOCodeWord] =
        Dictionary(uniqueKeysWithValues: (letters + digits).map { ($0.character, $0) })

    /// The code word for `character`, ignoring case and diacritics ("é" gives Echo).
    static func lookup(_ character: Character) -> NATOCodeWord? {
        let folded = String(character)
            .folding(options: [.caseInsensitive, .diacriticInsensitive], locale: nil)
            .uppercased()
        guard let first = folded.first, folded.count == 1 else { return nil }
        return table[first]
    }
}

/// One entry in the spelling of typed text.
struct SpelledItem: Identifiable {
    enum Content {
        case code(NATOCodeWord)
        case space
        case other(Character)
    }

    /// Position in the text; letters repeat, so the character can't be the identity.
    let id: Int
    let content: Content

    static func spell(_ text: String) -> [SpelledItem] {
        text.enumerated().map { index, character in
            let content: Content
            if let code = NATOCodeWord.lookup(character) {
                content = .code(code)
            } else if character.isWhitespace {
                content = .space
            } else {
                content = .other(character)
            }
            return SpelledItem(id: index, content: content)
        }
    }
}

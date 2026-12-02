import SwiftUI

/// A single phoneme on the chart, with an example word.
struct IPASymbol: Identifiable, Hashable {
    let symbol: String
    let word: String
    /// Letters inside `word` that produce the sound.
    let highlight: String

    var id: String { symbol }
}

enum IPACategory: String, CaseIterable, Identifiable {
    case monophthongs
    case diphthongs
    case consonants

    var id: String { rawValue }

    var title: String {
        switch self {
        case .monophthongs: "Monophthongs"
        case .diphthongs: "Diphthongs"
        case .consonants: "Consonants"
        }
    }

    var tint: Color {
        switch self {
        case .monophthongs: .blue
        case .diphthongs: .purple
        case .consonants: .orange
        }
    }

    var symbols: [IPASymbol] {
        switch self {
        case .monophthongs: Self.monophthongList
        case .diphthongs: Self.diphthongList
        case .consonants: Self.consonantList
        }
    }

    private static let monophthongList: [IPASymbol] = [
        .init(symbol: "iː", word: "see", highlight: "ee"),
        .init(symbol: "ɪ", word: "sit", highlight: "i"),
        .init(symbol: "ʊ", word: "book", highlight: "oo"),
        .init(symbol: "uː", word: "too", highlight: "oo"),
        .init(symbol: "e", word: "bed", highlight: "e"),
        .init(symbol: "ə", word: "about", highlight: "a"),
        .init(symbol: "ɜː", word: "bird", highlight: "ir"),
        .init(symbol: "ɔː", word: "saw", highlight: "aw"),
        .init(symbol: "æ", word: "cat", highlight: "a"),
        .init(symbol: "ʌ", word: "cup", highlight: "u"),
        .init(symbol: "ɑː", word: "car", highlight: "ar"),
        .init(symbol: "ɒ", word: "hot", highlight: "o"),
    ]

    private static let diphthongList: [IPASymbol] = [
        .init(symbol: "ɪə", word: "here", highlight: "ere"),
        .init(symbol: "eɪ", word: "day", highlight: "ay"),
        .init(symbol: "ʊə", word: "tour", highlight: "our"),
        .init(symbol: "ɔɪ", word: "boy", highlight: "oy"),
        .init(symbol: "əʊ", word: "go", highlight: "o"),
        .init(symbol: "eə", word: "hair", highlight: "air"),
        .init(symbol: "aɪ", word: "my", highlight: "y"),
        .init(symbol: "aʊ", word: "now", highlight: "ow"),
    ]

    private static let consonantList: [IPASymbol] = [
        .init(symbol: "p", word: "pen", highlight: "p"),
        .init(symbol: "b", word: "bad", highlight: "b"),
        .init(symbol: "t", word: "tea", highlight: "t"),
        .init(symbol: "d", word: "dog", highlight: "d"),
        .init(symbol: "tʃ", word: "chair", highlight: "ch"),
        .init(symbol: "dʒ", word: "jam", highlight: "j"),
        .init(symbol: "k", word: "cat", highlight: "c"),
        .init(symbol: "ɡ", word: "go", highlight: "g"),
        .init(symbol: "f", word: "fish", highlight: "f"),
        .init(symbol: "v", word: "van", highlight: "v"),
        .init(symbol: "θ", word: "think", highlight: "th"),
        .init(symbol: "ð", word: "this", highlight: "th"),
        .init(symbol: "s", word: "see", highlight: "s"),
        .init(symbol: "z", word: "zoo", highlight: "z"),
        .init(symbol: "ʃ", word: "ship", highlight: "sh"),
        .init(symbol: "ʒ", word: "vision", highlight: "si"),
        .init(symbol: "m", word: "man", highlight: "m"),
        .init(symbol: "n", word: "no", highlight: "n"),
        .init(symbol: "ŋ", word: "sing", highlight: "ng"),
        .init(symbol: "h", word: "hat", highlight: "h"),
        .init(symbol: "l", word: "leg", highlight: "l"),
        .init(symbol: "r", word: "red", highlight: "r"),
        .init(symbol: "w", word: "wet", highlight: "w"),
        .init(symbol: "j", word: "yes", highlight: "y"),
    ]
}

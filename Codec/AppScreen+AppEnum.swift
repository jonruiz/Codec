import AppIntents

extension AppScreen: AppEnum {
    static let typeDisplayRepresentation: TypeDisplayRepresentation = "Screen"

    // Titles and icons mirror `displayName` and `systemImage`; AppEnum needs literals.
    static let caseDisplayRepresentations: [AppScreen: DisplayRepresentation] = [
        .ipa: DisplayRepresentation(
            title: "IPA Pronunciation",
            subtitle: nil,
            image: .init(systemName: "character.phonetic"),
            synonyms: ["IPA", "International Phonetic Alphabet", "phonetic", "pronunciation", "vowels", "consonants"]
        ),
        .nato: DisplayRepresentation(
            title: "NATO Alphabet",
            subtitle: nil,
            image: .init(systemName: "textformat.abc"),
            synonyms: ["NATO", "phonetic alphabet", "spelling alphabet", "radio alphabet", "ICAO", "alfa bravo"]
        ),
    ]
}

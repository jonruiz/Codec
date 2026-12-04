# NATO phonetic alphabet screen

**Status:** Implemented in `172c329`; the Numbers section was added afterwards. Verification: the build succeeds and the portrait and typed-text previews were checked. The landscape preview, the IPA chart after the background refactor, an app run, and the Dynamic Type and VoiceOver checks are still outstanding.

## Context
A second reference screen: the NATO/ICAO spelling alphabet. With an empty text field it lists Alfa–Zulu in order, then a Numbers section with the digit words. Typing spells the text, with ICAO words for digits (Zero, One, Two, Tree, Four, Fife, Six, Seven, Eight, Niner). It uses the manuscript look of the IPA chart. Each code word has a bold tinted initial and the rest in ink: vowel words (Alfa, Echo, India, Oscar, Uniform) in `ManuscriptRed`, other letters in `ManuscriptBlue`, digits in `ManuscriptGold`.

## Files
- `ManuscriptBackground.swift`: `View.manuscriptBackground()`, the paper gradient and red tint, shared with `IPAChartView`.
- `NATOAlphabet.swift`: `NATOCodeWord` (letters, digits, case- and diacritic-insensitive `lookup`) and `SpelledItem.spell(_:)`.
- `NATOTileView.swift`: ruled tile with the letter, the rubricated code word and the pronunciation. Spaces and punctuation get a plain tile.
- `NATOAlphabetView.swift`: text field plus a grid with 4 columns when narrow and 7 when the container is 700pt or wider.
- `AppScreen.swift`: new `natoAlphabet` case.

## Verification
1. `BuildProject`, then `RenderPreview` in portrait, landscape and with typed text ("Hi 42!").
2. `RenderPreview` of `IPAChartView` to confirm the background refactor changed nothing.
3. Run the app, switch to the screen, type, clear, and scroll clear of the switcher.
4. Dynamic Type at the largest sizes, and VoiceOver on the tiles.

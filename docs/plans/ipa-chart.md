# IPA chart as the app's first view

**Status:** Implemented in `82b9992`, `c99ffac` and `95079c9`; later restyled in `39efb0f`, `985de38` and `704ca32`, and its navigation bar was replaced by the floating switcher in `82dc016` (see `floating-screen-switcher.md`). Verification: the build succeeds and the owner reviewed the chart on screen. The Dynamic Type, iPad split view and VoiceOver checks are still outstanding. Differences from the original plan as built: 16 single vowels and 9 diphthongs (the card has more symbols than first planned), diphthongs use 3 columns, example words follow the reference card, the colors are the manuscript palette instead of system blue, purple and orange, and the `NavigationStack` and title are gone.

## Context
Codec is a SwiftUI app whose first screen should be the classic English IPA classroom chart: a tile grid of single vowels (monophthongs), diphthongs and consonants. Each tile shows the symbol and an example word, with the letters that make the sound highlighted (for example **sh**ip). It has to look good on iPhone, iPad and the foldable iPhone Duo in every orientation and window size.

## Data: `Codec/IPASymbol.swift`
- `IPASymbol` has `symbol`, `word` and `highlight`. `highlight` is a literal substring of `word`; the first match is highlighted. `id` is the symbol.
- `IPACategory` has `.monophthongs`, `.diphthongs` and `.consonants`, each with a title, a tint and a static `symbols` list in classic chart order.
- Content follows the owner's reference card:
  - **Monophthongs (16, 4×4):** iː ɪ ʊ uː / e ə ɜː ɔː / ɛ ɚ ɝ ɔ / æ ʌ ɑː ɒ
  - **Diphthongs (9, 3×3):** ɪə eɪ oʊ / ʊə ɔɪ əʊ / eə aɪ aʊ
  - **Consonants (24):** voiceless/voiced pairs, then nasals and approximants.
- Some sounds share an example word, as on the card (bed, bird, cloth, gold). Both British and American symbols are present; the card mixes them and the chart does too.

## Views
- **`IPATileView.swift`:** ruled-frame tile. The symbol is a large serif font from a text style, so it scales with Dynamic Type. The example word is an `AttributedString` with the highlight range larger, bold and tinted. The tile is one accessibility element labeled "ʃ, as in ship".
- **`IPAChartView.swift`:** a `ScrollView` whose layout depends on the container width, measured with `onGeometryChange`. It never checks the device idiom, screen size or orientation, so it works in split view, Stage Manager and when a foldable opens or closes.
  - **Wide (700pt or more):** single vowels (4 columns) and diphthongs (3 columns) side by side, consonants below in 8 columns.
  - **Narrow:** the three sections stacked, with 4, 3 and 4 columns.
  - Content is capped at 1100pt wide and centered. Scrolling clears the floating switcher through `.switcherClearance()`.
- **`ContentView` / `AppScreen`:** the chart is the `ipaChart` case of `AppScreen`.

## Verification
1. `BuildProject` succeeds and `XcodeRefreshCodeIssuesInFile` is clean on the touched files. (Done at each commit.)
2. `RenderPreview` of `IPAChartView` in portrait and landscape.
3. iPhone and iPad simulators in portrait and landscape: all 49 tiles appear, nothing clips, and the layout switches between narrow and wide.
4. iPad split view and Stage Manager windows resize without breaking the layout.
5. Dynamic Type at the largest accessibility sizes, and VoiceOver reading each tile.

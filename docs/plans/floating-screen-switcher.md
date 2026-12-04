# Top-level navigation: floating Liquid Glass screen switcher

**Status:** Implemented in `82dc016`. Verification steps 2–6 are still outstanding (simulator, iPad, VoiceOver). Differences from the plan as built: scroll tracking lives in the `switcherClearance()` modifier, the corner is set by `SwitcherLayout.alignment`, the panel height is a fixed 420pt, swipe-down-to-close isn't implemented, and Reduce Motion disables the animation instead of fading.

## Context
Codec (iOS/iPadOS 27, iPhone + iPad) will grow from one screen (`IPAChartView`) to 10+ peer screens. The user wants switching that's fast and searchable, and that takes no permanent space from content: no tab bar, no navigation bar, no title. Approach: one small floating glass pill. Tapping it morphs it into a glass panel with a search field and every screen, grouped.

## Placement: lower-right corner (compared against upper-left)

| | Upper-left | **Lower-right (chosen)** |
|---|---|---|
| Content under it at rest | Covers the first section header ("Monophthongs"). Needs a top content margin about one pill high, which is basically title space back | Nothing: at rest it sits over the middle of the consonant grid, and the content is designed to scroll under glass |
| End-of-scroll clearance | Not needed | Bottom `contentMargins` so the last tile row can scroll clear of it. Only costs space at the very end of scrolling |
| Top edge | Needs a scroll edge effect behind both the status bar and the pill | Status bar only (a soft top edge effect) |
| Bottom edge | — | A soft bottom edge effect keeps the pill readable over busy tiles |
| iPad windowed mode | **Collides with the system window controls** (top-leading). The HIG says to move items inward when they show, so its position would shift | No conflict |
| Reach (iPhone, one-handed) | Hardest spot to reach | Easiest spot to reach |
| Opening + keyboard | Panel drops down with search at the top, keyboard at the bottom (like Spotlight). Most room for results | Panel grows up and left. Search field sits at its bottom and rides up with the keyboard. Less room in iPhone landscape, so cap the height and scroll |
| Reads as a title | Yes, naturally | Less so, but it still shows the screen name |

Lower-right wins on content impact, reach and iPad windowing. Placement is in one place (an `alignment` plus a corner inset in `ContentView`), so moving it later is cheap.

## Design
**At rest:** a capsule sits in the bottom-trailing corner. It's inset from the screen edges by the same amount on both sides so it lines up with the curved display corner. It shows the current screen's icon and name ("IPA Chart"). Putting the name there tells people where they are, which matters once the title is gone, and makes the control self-explanatory. When the user scrolls down it shrinks to an icon-only circle, staying anchored to the trailing edge (it shrinks toward the corner). It expands again when they scroll up or reach the top.

**Open:** tapping the pill morphs it (`GlassEffectContainer` + `glassEffectID`) into a glass panel anchored to the same corner. On iPhone it's full width minus the margins. On iPad it's a fixed width of about 380pt, so it doesn't stretch across a big window:
- The search field sits at the bottom of the panel, where the thumb already is. It's focused automatically, so the keyboard comes up and you can type right away.
- Above it is the list of screens, grouped by section, with a checkmark on the current one. Typing filters by title and keywords (e.g. "morse", "phonetic", "NATO").
- Pressing Return picks the top match, and tapping a row picks that screen. Tapping the dimmed backdrop, swiping down or pressing Esc closes the panel.

**iPad keyboard:** ⌘K opens the switcher, and ⌘1…⌘9 jump straight to the first nine screens.

## Implementation

### 1. `Codec/Codec/AppScreen.swift` (new): the registry
```swift
enum AppScreen: String, CaseIterable, Identifiable {
    case ipaChart
    var id: Self { self }
    var title: LocalizedStringResource      // "IPA Chart"
    var systemImage: String                 // "character.phonetic"
    var group: AppScreenGroup               // menu sections, once there are many
    var keywords: [String]                  // extra search terms
    @ViewBuilder var content: some View     // IPAChartView()
}
```
It also holds a static `matching(_ query:)` helper that does case- and diacritic-insensitive matching on the title and keywords. Adding a screen means adding one case.

### 2. `Codec/Codec/ScreenSwitcher.swift` (new): pill and panel
- `ScreenSwitcher(selection: Binding<AppScreen>, isPresented: Binding<Bool>)`.
- **Pill:** `Button` with `Label(selection.title, systemImage:)`, `.glassEffect(.regular.interactive())`, `.glassEffectID("switcher", in: ns)`. It reads a `isCompact` flag from the root to show icon only.
- **Panel:** a `VStack` with a `ScrollView` of grouped rows, then a `TextField` with `@FocusState`. Its `.glassEffect(in: .rect(cornerRadius: 28))` uses the same `glassEffectID` so it morphs from the pill. Height is capped at about 60% of the container.
- **Accessibility:** the pill gets the label "Switch screen" and its value is the current screen's name. The panel gets `.accessibilityAddTraits(.isModal)` and `.accessibilityAction(.escape)`. With Reduce Motion on, it falls back to an opacity transition. Text uses Dynamic Type.

### 3. `ContentView.swift`: the root
- `@SceneStorage("selectedScreen") var selection: AppScreen = .ipaChart` and `@State var isSwitcherPresented`.
- `ZStack(alignment: .bottomTrailing)`: `selection.content`, a dimming backdrop when the panel is open, and `ScreenSwitcher` in the corner. One `switcherCorner` constant holds the alignment and inset, so moving the switcher is a one-line change.
- The switcher stays **inside** the safe area. Only the content's background uses `.ignoresSafeArea()`. That keeps the pill above the home-indicator gesture zone and clear of the Dynamic Island side inset in landscape. Don't use `defersSystemGestures`.
- `.scrollEdgeEffectStyle(.soft, for: .bottom)` keeps the pill readable over tiles. Check whether the system already applies it to an overlay; if not, host the pill in `safeAreaBar(edge: .bottom, alignment: .trailing)`, which brings the edge effect and bottom inset automatically. The catch with `safeAreaBar` is that it insets the full width.
- Track scroll direction with `.onScrollGeometryChange` to drive the pill's `isCompact` flag.
- No `NavigationStack` at the root. A future screen that needs drill-down can have its own stack with the bar hidden.

### 4. `IPAChartView.swift`: remove the chrome
- Delete `NavigationStack`, `.navigationTitle`, and `.toolbarBackground`. Keep the gradient background (`.ignoresSafeArea()`), `.tint`, and the width-driven layout.
- Add `.contentMargins(.bottom, <pill height + spacing>, for: .scrollContent)` so the last row of consonants can scroll clear of the pill. Each future screen needs the same margin, so it lives in a shared modifier like `.switcherClearance()` defined in `ScreenSwitcher.swift`.
- At the top, content scrolls under the status bar. Try `.scrollEdgeEffectStyle(.soft, for: .top)` and check how the paper gradient looks. If it's ugly, add a thin top `safeAreaBar` with a clear background so there's an edge effect without a title.

### 5. `CodecApp.swift`
- `.commands { CommandMenu("Screens") { … } }` with ⌘K and ⌘1–9. They reach the root's state through `@FocusedValue` bindings that `ContentView` publishes with `.focusedSceneValue`.

## Trade-offs to accept
- **Less discoverable than a tab bar:** you see one screen at a time. The pill showing the screen name, plus search, makes up for most of that.
- **Custom control:** this is more code than a stock `TabView`, and accessibility and keyboard support have to be done by hand (covered above). Fallback if the morphing panel turns out fiddly: the pill presents a `.sheet` with `.presentationDetents([.medium, .large])` and `.searchable`. That's much less custom work, at the cost of the morph animation.
- **State resets on switch:** each screen is rebuilt when you switch to it, so scroll position resets. Fine for reference charts; screens can opt into `@SceneStorage` if needed.

## Verification
1. `BuildProject` succeeds, and `XcodeRefreshCodeIssuesInFile` is clean on the touched files.
2. `RenderPreview` of `ContentView`: the chart has no nav bar, the pill floats at the bottom, and the last row isn't covered.
3. iPhone simulator, light and dark: the pill shrinks and grows with scrolling. Tapping it morphs into the panel with the keyboard focused, and typing filters. Return, tapping a row, tapping the backdrop and swiping down all behave correctly. Check the status bar area while scrolling.
4. To exercise switching, search and relaunch restore, add a temporary second `AppScreen` case. Remove it afterward or keep it as a stub.
5. iPad simulator: portrait, landscape, split view and windowed mode (check the corner inset and that the panel width is capped); ⌘K, ⌘1, Esc. iPhone landscape: the panel plus keyboard still shows at least 3 results. In both orientations, swiping up from the home indicator and swiping sideways along the bottom edge never trigger the pill, and tapping the pill never triggers those gestures.
6. VoiceOver: the pill reads "Switch screen, IPA Chart", the panel traps focus, and the escape gesture closes it. Check that the largest accessibility text size still lays out.

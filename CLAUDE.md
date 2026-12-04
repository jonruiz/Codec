# Codec

iOS/iPadOS 27 SwiftUI app (iPhone + iPad): a code and signal reference, starting with the IPA chart.

## Navigation
- Screens are peers, registered in `AppScreen` (`Codec/AppScreen.swift`). The enum holds only short cases (`.ipa`, `.nato`); add a screen by adding a case, then its `displayName`, icon, group, keywords and content in the extensions.
- External opens (App Intents, `codec://<screen>` URLs) both route through `ContentView.show(_:)`. `AppScreen` raw values are persisted IDs; never change one. A new screen also needs an entry in `AppScreen+AppEnum.swift`.
- No tab bar or navigation bar. A floating glass switcher (`ScreenSwitcher.swift`) sits bottom-trailing; its corner is set by `SwitcherLayout.alignment`.
- Each screen lives in its own folder (`Codec/<Screen>/`) with its views and models. Code used by more than one screen stays at the top level.
- Scrolling screens apply `.switcherClearance()` so content can scroll clear of the switcher.

## Theme
- The accent color is `ManuscriptBlue`, set app-wide in build settings. Screens don't set `.tint`; use `Color.accentColor` for accent elements.

## Code
- SwiftUI and Swift concurrency only; no Combine.

## Plans and docs
- Write plans to `docs/plans/<topic>.md` (plain topic name, no date) in the repo, not outside it.
- Start each plan with a `Status:` line and update it when work lands or the build differs from the plan.

## Git
- Keep commits small and unrelated changes separate.
- Don't commit unless asked.

## Keeping this file current
- If a task changes a convention or pattern described here, or you find a rule here is wrong, propose the update to this file in the same change and say why.
- Keep it short. Don't add things the code already shows, or one-off decisions (those go in `docs/plans/`).

# App Intents and deep links for opening screens

**Status:** Implemented; the build succeeds and the built metadata contains the shortcut and its phrases. Not yet working on a physical iPhone: "Open Screen" did not show in the Shortcuts app and the Siri phrases didn't respond, possibly because the system hadn't indexed the app yet (waiting, then a TestFlight install). Not yet checked: `simctl openurl` (`codec://nato`, `codec://ipa`) and two iPad windows.

Siri, Shortcuts, Spotlight and future widgets need to open Codec on a specific screen. The App Intent and the `codec://<screen>` URL are separate, thin entry points. Both resolve to an `AppScreen` and call `ContentView.show(_:)`. Neither triggers the other.

- `OpenScreenIntent` is a `TargetContentProvidingIntent`. `ContentView` handles it with `.onAppIntentExecution`, so the screen is chosen per scene. `selection` stays in `@SceneStorage`, with no shared navigator.
- `AppScreen` raw values (`"ipa"`, `"nato"`) are persisted IDs (intents, URLs, saved shortcuts). Never change one.
- `AppScreen` is `nonisolated` and `Sendable` so it can be an `AppEnum`; `content` stays `@MainActor`.

## Files
- `AppScreen+AppEnum.swift`: `AppEnum` conformance. Titles and icons mirror `displayName` and `systemImage`.
- `AppScreen+URL.swift`: `codec://<rawValue>`. The path is left free for future detail.
- `AppIntents/OpenScreenIntent.swift` and `AppIntents/CodecShortcuts.swift`: the intent and its Siri phrases.
- `ContentView.swift`: `.onOpenURL` and `.onAppIntentExecution`, both calling `show(_:)`.
- Info.plist: `CFBundleURLTypes` registers the `codec` scheme.

## Deferred
- Moving `content` out of `AppScreen.swift` when a widget extension shares `AppScreen`.
- The widget target.
- A `Destination` type for detail within a screen.
- A test target.

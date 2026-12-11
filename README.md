# Compile Errors: Drift

Volume I · Field. The second instrument in the *World's Compile Errors* series:
the phone stops listening and starts reading the room's posture — gravity,
magnetic field, air pressure, rotation.

## State

| Item | Status |
|---|---|
| Engine, theme, narrative layer, progress | reused from Field Notes, rewired |
| Sensor layer (`Sources/Senses/Sense.swift`) | CoreMotion device motion + CMAltimeter, relative readings only |
| Twelve files, copy and verdicts | written (see `Sources/Core/Levels.swift`, `Narrative.swift`) |
| Judging | by conclusion, not by number |
| Simulator / CI | archived-trace fallback, screenshots on every push |
| Device build + signed IPA | done (build 1, `发布/Drift-1.0-1.ipa`) |
| App Store record | done (app id 6845918974, `com.lixing.compileerrorsdrift`) |
| TestFlight internal | build 1 attached to `Drift Internal`, tester invited |
| Store metadata, screenshots for the store, price, availability, review | not started |

## Build

```
brew install xcodegen
xcodegen generate
xcodebuild -project Drift.xcodeproj -scheme Drift -sdk iphonesimulator build
```

Screenshots: `.github/workflows/shots.yml` (launches with `--screen=prologue|home|level|archive`).

## Known gaps

1. Live tuning of the four primitives against real rooms — the values in the
   files are the archive's, the phone produces the room's.
2. Barometer fallback for Wi-Fi iPads (files 03 and 07 need a magnetic variant).
3. No IPA, no TestFlight, no App Store record yet.

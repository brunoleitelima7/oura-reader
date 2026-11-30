# Tasks

## 1. Gates and data audit

- [ ] 1.1 Confirm `setup-oura-reader`, `enable-ring-measurements` and `ring-onboarding` are archived (`openspec list` shows none of them active) and the phone has at least three synced nights; stop and ask Bruno if not.
- [ ] 1.2 On the phone use "Export raw ring data", copy the `.db` to the Mac outside the repo, run `cargo run --release -p oura-cli -- --db <file> dashboard` and save the JSON from `http://127.0.0.1:8090/api/summary` outside the repo; fill the "Gen3 model free" column of the data inventory in design.md (present, sometimes, never) and verify every row has a value.
- [ ] 1.3 Write `apps/ios/OuraApp/Fixtures/summary-sample.json` with the audited shape and synthetic values, plus `summary-never-synced.json`, `summary-stale.json` and `summary-partial-night.json`; verify each decodes into `Summary` in a unit test and contains no real values.
- [ ] 1.4 Share the audit with Bruno and get the Figma file link and frame names; record them in design.md Open Questions as resolved. Stop here until the link exists.

## 2. Tokens

- [ ] 2.1 Read the Figma variables with `get_variable_defs` and write `DesignSystem/Tokens.swift` (colors light and dark, type mapped to text styles, spacing, radius, motion with Reduce Motion fallback); add a `TokensPreview` swatch view and verify in Xcode previews that light and dark match Figma.
- [ ] 2.2 Point every `Obs` color and font at the new tokens; verify the app builds and runs on the simulator with the new palette on the old screens.
- [ ] 2.3 Add `apps/ios/scripts/check_tokens.sh` as described in design.md; verify it fails on a planted literal and passes on `DesignSystem/` and `Screens/`.
- [ ] 2.4 Build shared components from the Figma component set (metric tile, section header, chart frame, empty state, stale banner) in `DesignSystem/Components/`; verify each has light, dark and largest text size previews.

## 3. Screens

Each screen task: build from its Figma frame with `get_design_context`, add previews for the normal, never synced, stale and partial fixtures, give charts VoiceOver descriptions, and verify by comparing the preview with `get_screenshot` of the frame, running `check_tokens.sh`, and running Xcode's Accessibility Inspector audit with no warnings.

- [ ] 3.1 `Screens/TodayScreen.swift`: digest, last night, today's activity, four vitals with baseline comparison, stale banner, never synced state; verify as above.
- [ ] 3.2 `Screens/NightScreen.swift`: timing, durations, stages and shares when available, overnight HR, HRV, temperature and movement, previous and next night; verify as above, including the partial fixture showing "stages not available" with no empty chart.
- [ ] 3.3 `Screens/DayScreen.swift`: 96 slot activity profile, steps, calories, distance, previous and next day; verify as above.
- [ ] 3.4 `Screens/TrendsScreen.swift`: HRV, resting HR, skin temperature, SpO2, time asleep with 7, 30 and 90 day ranges and baselines (and imported history styling if `import-oura-export` is archived); verify as above.
- [ ] 3.5 `Screens/RingScreen.swift`: device info, last sync, sync with progress, and entry points to measurements, key, profile, import, diagnostics, raw data and factory reset, reusing the existing logic from `SyncView`; verify as above and that every existing action still works on the simulator.

## 4. Switch over

- [ ] 4.1 Replace `RootView`'s content with the Figma navigation over the five screens, keeping `RingSync`, automatic sync and launch argument hooks as they are; verify on the simulator that Today, Trends and Ring are one tap away from every screen.
- [ ] 4.2 Delete views that are no longer referenced (old Today card, report views, `Obs`), then remove `Theme.swift`; verify the scheme builds, unit tests pass and `git grep -n "Obs\." -- apps/ios/OuraApp` prints nothing.
- [ ] 4.3 Update `CLAUDE.md` with the token rule and the screen file layout; verify it names `DesignSystem/`, `Screens/` and `check_tokens.sh`.

## 5. Integration (on ring)

- [ ] 5.1 Install on Bruno's iPhone and use it for three days with real syncs; verify with Bruno that every screen matches the Figma intent on real data, in light and dark, and note any field that turned out missing as a follow up change. (on ring)

## Workflow follow-up

- Archive with `openspec archive redesign-ui`.

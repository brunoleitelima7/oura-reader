# Design

## Context

Current UI (upstream):
- `Theme.swift` defines `enum Obs` (paper and ink colors, semantic good and bad, sleep stage hues, serif, sans and mono fonts). Views call `Obs.*` directly.
- `OuraApp.swift` (~1.3k lines) holds `RootView`, `TodayCard`, `AllDaysView`, `SyncView`, the pairing card and many sheets. `Reports.swift` (~1.9k lines) holds `DayReportView`, `SleepReport`, `ActivityReport`, `Polysomnograph`, sleep score, sleep debt and illness cards. `Components.swift` holds `Sparkline`, `VitalCell`, `VitalTrendView`, `Hypnogram`, `MovementRidge`.
- Every view renders `Summary` (`Models.swift`), decoded from the shared Rust `build_summary()` JSON. That contract does not change here.

Model free build limits: anything behind `#if TORCH` is compiled out (SleepNet hypnogram, CVA, activity and workout detection, torch illness model). Workouts and CVA are therefore not available. Sleep stages depend on what the Gen3 ring and the model free summary provide, which is why task 1.2 audits real data before any screen is designed around a field.

Data inventory (fill the "Gen3 model free" column in task 1.2):

| Screen | Summary fields | Gen3 model free |
| --- | --- | --- |
| Today | `digest`, latest `nights` row (`start`, `end`, `in_bed_h`, `hypnogram`), `activity_daily[today]`, `vitals.hrv`, `vitals.rhr`, `vitals.hr`, `skin_temp` and `spo2_mean` of that row, `sleepDebt`, `symptoms` | TBD |
| Night | `NightRow` timing, `in_bed_h`, `deep_pct`/`light_pct`/`rem_pct`/`wake_pct`, `efficiency`, `stages_5min`, `series` (hr, hrv, temp, motion), `autonomic` | TBD |
| Day | `activity_profile[day]` (96 × 15 min MET), `activity_daily[day]` (steps, active and total kcal, distance) | TBD |
| Trends | `vitals.hrv.series`/`baseline`, `vitals.rhr.series`/`baseline`, per night `skin_temp`, `spo2_mean`, `in_bed_h` | TBD |
| Ring | `device` (serial, firmware, synced), `clock.warnings`, `profile` | TBD |

Simulator: all of it through fixtures. Real ring: the final week of use.

## Goals / Non-Goals

**Goals:**
- The app looks and reads like Bruno designed it, because he did.
- Visual changes after this are Figma edits plus token updates.

**Non-Goals:**
- New metrics or algorithms. If a design needs data the summary lacks, that becomes its own change.
- iPad, widgets, Apple Watch. Later changes.
- Touching Bluetooth, sync, storage, `Models.swift` decoding or the Rust core.

## Decisions

- **Figma is the source.** Bruno designs the five screens, their states and a variables collection in Figma. The agent reads them through the Figma MCP (`get_variable_defs`, `get_design_context`, `get_screenshot`), following the `figma-design-to-code` skill, and adapts to SwiftUI rather than pasting generated code.
- **Tokens in `DesignSystem/Tokens.swift`**: `Color` tokens via asset catalog color sets or adaptive `UIColor` (light and dark), type tokens mapped to `Font.TextStyle` so Dynamic Type works, spacing and radius as `CGFloat` constants, motion as `Animation` values that fall back to none under Reduce Motion. Names are Figma variable names in lowerCamelCase.
- **Migrate through an alias layer.** First point `Obs.*` at the new tokens so the existing app takes the new palette immediately and nothing breaks; then build new screens on tokens only; then delete `Obs`.
- **Strangler switch.** New screens live in `Screens/` beside the old ones. `RootView` switches to the new navigation only when all five screens and their states are done. Old views are deleted once unreferenced.
- **Charts** may use Swift Charts (system framework, no third party dependency) or `Canvas`, whichever matches the Figma frame more simply.
- **Fixture**: `Fixtures/summary-sample.json` with the real summary shape (from the audit) but synthetic values, plus variants for never synced, stale, and partial night. Every screen has previews for each.
- **Token check script** `apps/ios/scripts/check_tokens.sh` greps `Screens/` and `DesignSystem/Components` for `Color(red:`, `Color(hex`, `#colorLiteral`, `.font(.system(size:` and numeric `.padding(` literals, and exits non zero if found.

## Risks / Trade-offs

- **Designs that assume data the Gen3 model free build lacks.** → The audit (1.2) comes before Figma work and is shared with Bruno.
- **Large upstream files make merges painful once views are deleted.** → Keep upstream merges to the non UI layers after this change; note it in `CLAUDE.md`.
- **Two styles visible during migration.** → The alias layer means the palette changes on day one; only layout lags.

## Open Questions

- Figma file link and which page holds the app frames. Needed before task 2.1.
- Tab bar or a single Today hub with pushed screens. Decided in Figma; the spec only requires one tap access to Today, Trends and Ring.

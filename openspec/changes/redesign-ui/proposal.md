# Proposal

## Why

Bruno wants Oura Reader in his own design. Upstream's interface is another person's personal style ("Quiet Ink"), its visual values are referenced directly from every view, and most screens live in two very large files, so restyling it piece by piece would be slow and leave the two styles mixed.

## What Changes

- A single token set for color, type, spacing, radius and motion, taken from Bruno's Figma variables, with light and dark values. No visual literals in views.
- New screens built from Bruno's Figma frames: Today, Night, Day, Trends and Ring.
- Every screen handles the real data states: never synced, syncing, stale sync, and nights or days with missing metrics.
- Previews for every screen and state from a synthetic summary fixture, so design work does not need the ring.
- The old views are removed once nothing uses them.
- **Gates:** `setup-oura-reader`, `enable-ring-measurements` and `ring-onboarding` archived; at least three synced nights for a data audit; Bruno's Figma file link.

## Capabilities

### New Capabilities
- `visual-design`: The app's visual language: one token source, light and dark, Dynamic Type, motion and accessibility rules.
- `app-screens`: Which screens exist, what each one shows, how the user moves between them and days, and how each handles missing or stale data.

### Modified Capabilities

## Impact

- New `apps/ios/OuraApp/DesignSystem/` (tokens, base components), new `apps/ios/OuraApp/Screens/` (one file per screen), new `apps/ios/OuraApp/Fixtures/`
- `apps/ios/OuraApp/Theme.swift` (becomes an alias layer, then removed), `OuraApp.swift` (root view), `Components.swift` and `Reports.swift` (views removed as they are replaced)
- `apps/ios/OuraApp/project-ci.yml` (new sources and resources)
- No change to Bluetooth, sync, storage, the Rust core or the summary data contract.

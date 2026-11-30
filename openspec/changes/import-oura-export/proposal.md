# Proposal

## Why

The factory reset starts Oura Reader's history from zero, while years of Bruno's nights and days sit in his Oura account. Oura's Membership Hub export works without a membership and arrives as CSV within about 10 days, so importing it gives long term trends real depth from the first week.

## What Changes

- Import the Membership Hub export's CSV from the Files app. Picking the zip gets a one line explanation of how to unzip it in Files.
- Preview before saving: date range, number of days, which metrics were recognised and which columns were skipped.
- Keep imported days in their own store on the phone, separate from ring data. Importing a newer export updates days instead of duplicating them.
- Long term trends show imported days before the ring data starts, visibly marked as coming from the Oura export. Oura's own historic scores are shown as Oura scores, never mixed with Oura Reader's.
- One action deletes all imported data.
- **Gate:** the real export must be in hand before implementation. Its columns decide the mapping.

## Capabilities

### New Capabilities
- `history-import`: Bringing Oura account history into Oura Reader from an export file, how it is stored, shown next to ring data, and removed.

### Modified Capabilities

## Impact

- New `apps/ios/OuraApp/HistoryImport.swift` (parser, store, merge helpers) and its tests
- `apps/ios/OuraApp/Components.swift` (`VitalTrendView` series), `apps/ios/OuraApp/OuraApp.swift` (entry point in the sync sheet)
- `apps/ios/OuraApp/project-ci.yml` (new source files)
- No change to the Rust core, the ring event store or the summary JSON.

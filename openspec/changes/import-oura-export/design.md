# Design

## Context

Oura documents the Membership Hub export as a CSV download available with or without membership, which can take up to 10 days to be ready. The exact file layout is not documented and nobody on this project has opened one yet. open_oura calls the trends CSV daily aggregates, so expect one row per day.

Trends in the app come from `Summary.vitals` (HRV and resting HR series with baselines) and per night rows, rendered by `VitalTrendView` in `Components.swift`. All of that is built in Rust from ring events. This change stays in Swift so the shared core is untouched.

Simulator: everything, using a synthetic fixture. Real data: one run with Bruno's export at the end.

## Goals / Non-Goals

**Goals:**
- Years of history visible in trends from week one.
- Zero risk to ring data.

**Non-Goals:**
- Importing intraday series (heart rate curves, hypnograms) even if the export has them. Daily values only in this change.
- Writing imported data to Apple Health.
- Feeding imported data into Oura Reader's own baselines or scores. That could come later and would need its own change.

## Decisions

- **Mapping is decided from the real file.** Task 1.1 opens Bruno's export, lists every file and column, and records the mapping below before any parser code is written.

  | Target metric | Export column | Unit conversion |
  | --- | --- | --- |
  | date | TBD | |
  | sleep duration | TBD | |
  | average HRV | TBD | |
  | resting heart rate | TBD | |
  | temperature deviation | TBD | |
  | SpO2 average | TBD | |
  | steps | TBD | |
  | active calories | TBD | |
  | Oura sleep score | TBD | |
  | Oura readiness score | TBD | |
  | Oura activity score | TBD | |

  Columns not in the table are skipped and listed in the preview.
- **Storage: one Codable JSON file** `imported-history.json` in Application Support, holding one record per day keyed by date. A few thousand rows fit comfortably in memory, and it keeps import fully separate from the ring SQLite store (`DB.url`). Alternative: a table in the ring database. Rejected because it mixes sources and the ring store belongs to the Rust core.
- **CSV in, zip explained.** iOS has no public Foundation API to read zip archives, and this project avoids third party packages. The Files app unzips with one tap, so the importer takes the CSV; if a zip is picked it says to tap it in Files first and pick the CSV. Alternative: vendor a small zip reader. Rejected for now; revisit only if the export turns out to be many CSVs that must be read together.
- **Merge point**: a Swift helper takes the ring derived daily series and the imported records and returns one series with a per point source flag. `VitalTrendView` uses it and styles imported points (lighter, dashed) with a label.
- **Fixtures are synthetic.** Tests use a small hand written CSV with the same header as the real file. Bruno's real export never enters the repo.

## Risks / Trade-offs

- **Export layout may change between Oura releases.** → Header based column lookup, not positional; unknown files and columns are skipped, not fatal.
- **Metric definitions differ** (Oura's resting HR vs Oura Reader's). → Imported points are labelled; no blending.
- **The export may hold several CSVs** (for example one per data type). → Task 1.1 finds out. If daily values are spread across files, the importer accepts several CSVs picked together.

## Open Questions

- Which files and columns does the real export contain? Resolved by task 1.1.
- Does Bruno want Oura's historic scores visible at all, or only raw metrics? Ask before task 3.2.

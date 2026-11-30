# Tasks

## 1. Gate: inspect the real export

- [ ] 1.1 Get Bruno's Membership Hub export onto the Mac outside the repo. List every file in it and every column header, fill the mapping table in design.md, and write a synthetic fixture CSV with the same headers and three fake days into `apps/ios/OuraApp/Tests/Fixtures/oura-export-sample.csv`; verify the fixture contains no real values and `git status` shows no export files. Stop here and ask Bruno if the export has not arrived.
- [ ] 1.2 Resolve the open question about showing Oura's historic scores with Bruno and record the answer in design.md; verify the Open Questions section has no unresolved item that changes what gets built.

## 2. Parser and store

- [ ] 2.1 If task 1.1 found daily values spread over several CSVs, update design.md and the spec delta to accept several files picked together before writing the parser; verify design.md states one file or several.
- [ ] 2.2 Implement the header based CSV parser in new `HistoryImport.swift` producing one record per day plus the list of skipped columns; add unit tests for the fixture, a missing column, an extra column, and a non Oura CSV, and verify they pass.
- [ ] 2.3 Implement the JSON store in Application Support with upsert by date and delete all; add unit tests for importing the same fixture twice (count unchanged) and for delete all, and verify they pass.

## 3. UI

- [ ] 3.1 Add "Import Oura history" to the sync sheet: Files picker, preview (range, days, recognised metrics, skipped columns), Import and Cancel; add the new files to `project-ci.yml` and verify on the simulator with the fixture that Cancel saves nothing and Import saves three days.
- [ ] 3.2 Add the merge helper and use it in `VitalTrendView` so imported days fill dates without ring data, styled and labelled as Oura export; add a unit test for an overlapping day where the ring value wins, and verify it passes and the simulator shows the label.
- [ ] 3.3 Add "Delete imported history" with confirmation; verify on the simulator that trends return to ring data only.

## 4. Integration

- [ ] 4.1 Import Bruno's real export on his iPhone in airplane mode; verify the preview numbers look right to him, trends show the imported range with the label, and ring days are unchanged. (on ring: phone only)

## Workflow follow-up

- Archive with `openspec archive import-oura-export`.

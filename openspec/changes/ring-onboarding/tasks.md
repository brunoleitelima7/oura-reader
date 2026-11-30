# Tasks

## 1. Key handling

- [ ] 1.1 Add a key normalisation helper (strip whitespace, `-`, `:`, lowercase) in `RingSync.swift` and use it in the key field validation and in `Keychain.saveKey`; add unit tests in `apps/ios/OuraApp/Tests` for grouped, dashed, mixed case and invalid input, and verify they pass.
- [ ] 1.2 Save the key with `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly` and migrate an existing item once on launch; add a unit test that saves, loads and clears a key, and verify it passes on the simulator.
- [ ] 1.3 Search every export and log path (`Diagnostics.swift`, `RingSync.swift` diagnostics text, `RawData.swift`, `DayExport.swift`, `ResearchExport.swift`, backup export in `OuraApp.swift`) for the key; verify with a unit test that builds a diagnostics text after `Keychain.saveKey` and asserts the key, grouped or not, is absent.

## 2. Onboarding screens

- [ ] 2.1 Confirm with Bruno which reset methods apply to his ring (Oura app option present or not, dock LED sequence) and write the copy for the checklist; verify the copy is in `Onboarding.swift` and avoids em dashes.
- [ ] 2.2 Build `SwitchChecklistView` in new `Onboarding.swift` with the four ordered items, the reset consequences, and a pair button gated on all items; add it to `project-ci.yml` sources and verify on the simulator that the button enables only after all four items are checked.
- [ ] 2.3 Point the "Pair a factory reset ring" link in `OuraApp.swift` at the checklist; verify on the simulator that tapping it opens the checklist and does not start pairing.
- [ ] 2.4 Build `KeyBackupView` (grouped key, Copy, `ShareLink`, confirmation, dismiss blocked until confirmed) and present it after `RingSync.pair()` returns a newly minted key; verify with a SwiftUI preview that swipe down is blocked before confirming.
- [ ] 2.5 Add "Show key" to the sync sheet using `LocalAuthentication` and add `NSFaceIDUsageDescription` to `Info.plist`; verify on the simulator with enrolled Face ID that matching shows the key and failing does not.

## 3. Integration (on ring)

- [ ] 3.1 Do the switch for real: sync in the Oura app, request the Membership Hub export, reset the ring, run the checklist, pair. Verify the backup screen appears, save the key somewhere outside the phone, then verify "Turn on measurements" shows both measurements automatic. (on ring)
- [ ] 3.2 Start a sync, lock the phone right away, unlock after two minutes, and verify in diagnostics that the sync completed without a key read error. (on ring)
- [ ] 3.3 Wear the ring overnight, sync in the morning, and verify last night appears with heart rate, HRV and temperature. (on ring)

## Workflow follow-up

- Archive with `openspec archive ring-onboarding` after 3.3 passes.

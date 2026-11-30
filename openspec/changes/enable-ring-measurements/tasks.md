# Tasks

## 1. Rust core

- [ ] 1.1 In `crates/oura-core/src/lib.rs`, add the best effort `set_feature_mode` block to `RingSession::pair_inner` exactly as in design.md, after the key is verified and before `PairReport` is built; verify `cargo check -p oura-core` passes.
- [ ] 1.2 Add the `MeasurementReport` UniFFI record and the exported `RingSession::enable_measurements(key_hex: String)` with the same cancellation pattern as `pair`; verify `cargo check -p oura-core` passes.
- [ ] 1.3 Add a unit test for key parsing errors in `enable_measurements` (bad hex returns `SyncError::Failed` before any transport call), following the existing test module in `lib.rs`; verify `cargo test -p oura-core` passes.
- [ ] 1.4 Run `apps/ios/build-xcframework.sh`; verify `apps/ios/generated/oura_core.swift` now contains `enableMeasurements` and `MeasurementReport`, and commit the generated files in a separate commit.

## 2. Swift

- [ ] 2.1 Add `RingSync.enableMeasurements()` in `apps/ios/OuraApp/RingSync.swift` mirroring `pair()` (busy state, `WorkCoordinator` check, idle timer lock, `dlog` before and after, published report); verify the OuraApp scheme builds.
- [ ] 2.2 Call `enableMeasurements()` from `RingSync.pair()` after a successful pairing, and log each feature's result with `dlog("pair", …)`; verify the scheme builds.
- [ ] 2.3 Add the "Turn on measurements" row to the sync sheet support section in `OuraApp.swift`, disabled with an explanation when `Keychain.loadKey()` is nil, showing each feature's mode after a run; verify on the simulator that the row is visible and disabled with no key.

## 3. Integration (on ring)

- [ ] 3.1 After pairing in `ring-onboarding`, open the sync sheet, run "Turn on measurements", and verify both daytime HR and SpO2 show automatic. (on ring)
- [ ] 3.2 Wear the ring for a day and a night, sync twice a few hours apart, and verify in the raw data view (`RawDataView`) that daytime heart rate event kinds (for example `green_ibi_quality_event`) and SpO2 event kinds (for example `spo2_r_pi_event`) grow between the two syncs. Gen3 may use different event kinds than the Ring 5 examples; note which ones it uses in design.md. (on ring)
- [ ] 3.3 Export diagnostics and verify the pairing and measurement lines are present and the key is not. (on ring)

## Workflow follow-up

- Archive with `openspec archive enable-ring-measurements` after 3.2 passes.

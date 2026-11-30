# Design

## Context

open_oura's own README says it plainly: after pairing a ring yourself, daytime HR and SpO2 are off, because the official app turns them on at onboarding. Its CLI fixes this with `oura features --enable-hr --enable-spo2`, which calls `OuraClient::set_feature_mode(feature::DAYTIME_HR, feature_mode::AUTOMATIC)` and the same for `feature::SPO2` (`oura_protocol::protocol`, ids `0x02` and `0x04`, mode `0x01`). It reads state back with `OuraClient::feature_status(id)`.

open_health's iOS core (`crates/oura-core/src/lib.rs`, `RingSession::pair_inner`) installs and verifies the key but never calls either. Both functions exist at the pinned open_oura rev (`4f7957d3…`) and are not behind the `ble` cargo feature, so `oura-core` can call them.

Simulator: only compile and unit tests. Everything else needs the ring.

## Goals / Non-Goals

**Goals:**
- A ring paired from the phone records daytime HR and SpO2 from the first day.
- A way to check and repair this without a computer.

**Non-Goals:**
- Exposing every ring feature (exercise HR, resting HR, experimental). Only the two the official onboarding enables.
- Changing anything in open_oura.

## Decisions

- **Turn measurements on inside `pair_inner`, best effort.** Right after `client.authenticate(&key)` succeeds, before building `PairReport`:

  ```rust
  // A key only pairing leaves the ring's measurement features off: the official
  // app turns them on during its onboarding. Turn daytime HR and SpO2 on here so
  // a ring adopted from this iPhone actually starts measuring. Best effort: a
  // refusal must not undo a pairing that already succeeded.
  {
      use oura_protocol::protocol::{feature, feature_mode};
      for id in [feature::DAYTIME_HR, feature::SPO2] {
          let _ = client.set_feature_mode(id, feature_mode::AUTOMATIC).await;
      }
  }
  ```

  `PairReport` keeps its shape, so this part needs no binding change. Failures are logged on the Swift side by running the new action's read back after pairing (next decision), which keeps the Rust change minimal.

- **New exported `RingSession::enable_measurements(key_hex) -> MeasurementReport`.** Same pattern as `pair` and `factory_reset`: wrapped in the `stop` watch `select!` for cancellation, builds an `OuraClient` over `FfiTransport`, authenticates, sets both modes to automatic (collecting per feature errors instead of failing fast), then calls `feature_status` for each. `MeasurementReport` is a UniFFI record: a list of `{ name: String, mode: u8, ok: bool, error: Option<String> }`. Alternative: return a JSON string like `summary_json`. Rejected because a typed record is easier to render and test.
- **Swift: `RingSync.enableMeasurements()`** mirrors `pair()` (busy flag, `WorkCoordinator` check, idle timer lock, `dlog` lines) and publishes the report. `RingSync.pair()` calls it right after a successful pairing so the result lands in diagnostics.
- **UI: a row in the sync sheet's support section** ("Turn on measurements"), next to the existing factory reset row, showing each feature and its mode name (off, automatic, requested) after a run. Styling uses the current theme; `redesign-ui` restyles it later.

## Risks / Trade-offs

- **Mode byte meanings beyond `0x01` are partly unknown.** → Show the raw byte next to the name for anything other than off or automatic.
- **Feature support differs by firmware.** Gen3 Horizon is tested upstream; Heritage less so. → The report shows per feature errors instead of hiding them.
- **Regenerated bindings make a noisy diff.** → Commit generated files in their own commit.

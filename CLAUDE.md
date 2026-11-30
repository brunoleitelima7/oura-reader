# Oura Reader: repo guide for agents

Oura Reader is a personal iPhone app for one person and one Oura Gen3 ring. It reads the
ring directly over Bluetooth: no Oura account, membership, API or cloud. It is a fork of
[open_health](https://github.com/Th0rgal/open_health) (MIT), which builds on
[open_oura](https://github.com/Th0rgal/open_oura) for the BLE protocol, sync, decoders and
ported algorithms (pulled in as a pinned git dependency).

## Scope

- **iOS app only.** `apps/ios/OuraApp/` (SwiftUI) on `crates/oura-core` (UniFFI), rendering
  the JSON from `crates/oura-summary` (`build_summary`). The web dashboard (`dashboard/`,
  `crates/oura-cli` dashboard) is out of scope. Upstream's rule to keep web and iOS in sync
  does not apply here; do not port changes to `app.js`.
- **Model free only.** Never add, download, decrypt or reference Oura's proprietary model
  files (`.pt`, `.ptl`, classifier `.bin`) or libtorch. Code behind `#if TORCH` stays
  compiled out.
- Keep internal names (`OuraApp`, `oura-core`, Swift types) as upstream has them so
  `git merge upstream/main` stays cheap. Do not refactor unrelated upstream code.
- Do not change the pinned open_oura git rev unless an OpenSpec change says so.

## Building

- Build only from `apps/ios/OuraApp/project-ci.yml`, never `project.yml` (upstream's
  personal torch build). `project.yml` stays untouched so merges stay clean.
- Clean clone to Xcode project: `apps/ios/build_device.sh` (needs
  `apps/ios/OuraApp/Local.xcconfig`, see `Local.xcconfig.example`).
- Rust core changes: `cargo test -p oura-core`, then `apps/ios/build-xcframework.sh`
  (rebuilds `OuraCore.xcframework` and regenerates `apps/ios/generated/`) before any Swift
  uses them. Commit regenerated bindings in their own commit.
- Swift changes: `xcodegen generate --spec project-ci.yml` in `apps/ios/OuraApp`, then
  build the `OuraApp` scheme. Simulator harness: `apps/ios/OuraApp/build_run.sh`.

## Never commit

The ring auth key, any `oura.db` or other database, `Local.xcconfig`, Oura export files,
or real health data. Test fixtures use synthetic values only.

## The ring

- Never send factory reset, DFU or flight mode commands outside the existing, explicitly
  confirmed in-app actions. Never run destructive CLI commands against a real ring.
- Data never leaves the phone except through an export the user starts.

## Planned work: OpenSpec

Changes live in `openspec/changes/` (proposal, design, spec deltas, tasks), with project
context in `openspec/config.yaml`. Apply one with `/openspec-apply-change <name>`, archive
it with `openspec archive <name>` when all tasks are checked. Tasks marked "(on ring)" need
the physical ring; stop and ask when a task needs the ring, a Figma file or the Oura export
and it is not available. Do not fake data to get past a gate.

## UI copy

Concise, direct, not corporate. No em dashes in UI copy.

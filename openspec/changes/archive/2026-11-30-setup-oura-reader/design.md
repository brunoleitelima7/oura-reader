# Design

## Context

Upstream has two xcodegen specs. `project.yml` is the author's personal build: it links libtorch, bundles Oura's proprietary `.ptl` models and a local `oura.db`, and signs with his team (`BQ6Z84B8L5`). `project-ci.yml` is the Xcode Cloud build: model free, no bundled data, and the app can still pair and sync a real ring over Bluetooth. Torch only code sits behind `#if TORCH` and compiles out.

The Rust core (`crates/oura-core`) is built into `apps/ios/OuraCore.xcframework` by `apps/ios/build-xcframework.sh`, which also regenerates the UniFFI Swift bindings in `apps/ios/generated/`.

Everything here can be verified on the simulator except the Bluetooth permission prompt, which needs the iPhone.

## Goals / Non-Goals

**Goals:**
- One documented path from a clean clone to the app running on Bruno's iPhone.
- The app is clearly Bruno's: name, bundle id, signing.
- Upstream remains mergeable.

**Non-Goals:**
- Renaming Xcode targets, schemes, Swift types or Rust crates (`OuraApp`, `oura-core`). Internal names stay, so upstream merges stay cheap.
- Any visual redesign (see `redesign-ui`).
- TestFlight or App Store distribution.

## Decisions

- **Build from `project-ci.yml` only.** Leave upstream's `project.yml` in place untouched so merges stay clean, but every script and doc in this fork uses `--spec project-ci.yml`. Alternative considered: delete `project.yml`. Rejected because it creates a merge conflict on every upstream change to it.
- **Signing via `Local.xcconfig`.** `project-ci.yml` sets `configFiles` for Debug and Release to `Local.xcconfig`. A committed `Local.xcconfig.example` holds `DEVELOPMENT_TEAM = YOUR_TEAM_ID`. The real file is gitignored. Alternative: set the team in Xcode by hand. Rejected because `xcodegen generate` wipes it every time.
- **Bundle id `work.bleite.ourareader`.** Reverse of Bruno's domain. Changing it later only affects the Keychain item and Apple Health source name, so pick it once.
- **Logger subsystem and queue labels follow the bundle id**, so Console filtering works. Apple Health sample metadata prefix (`openoura.` in `HealthExport.swift`) becomes `ourareader.`; no samples exist yet so nothing is orphaned.

## Risks / Trade-offs

- **Free Apple ID signing**: a personal team can sign for a physical device, but installs expire after 7 days. If the HealthKit entitlement is rejected for the team in use, remove `com.apple.developer.healthkit` from `OuraApp.entitlements` and note that Apple Health export is off until a paid team is used. → Mitigation: task 4.3 checks this explicitly.
- **Upstream drift**: upstream moves fast. → Keep internal names, keep `project.yml`, and merge `upstream/main` before starting each later change.

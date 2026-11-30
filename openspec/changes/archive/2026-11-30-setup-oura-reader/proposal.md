# Proposal

## Why

Bruno's Gen3 ring has no active Oura membership, so the Oura API and Apple Health sync are closed to him. open_health already reads the ring over Bluetooth with a SwiftUI app and a shared Rust core, so forking it gives a working data path on day one; this change makes that fork build on Bruno's Mac and iPhone as his own app, without Oura's proprietary models.

## What Changes

- Fork open_health into Bruno's GitHub as `oura-reader`, keeping an `upstream` remote for future merges.
- Make the model free xcodegen spec (`project-ci.yml`) the one local build, with no libtorch, no `.ptl` models and no bundled `oura.db`.
- Rename the app to Oura Reader: display name, bundle id `work.bleite.ourareader`, permission texts, logger subsystem.
- Move signing out of the committed project into a gitignored `Local.xcconfig`, removing upstream's team id.
- Credit open_health and open_oura in the README and in the app's build stamp, keeping the MIT license.
- Replace upstream's agent guide (CLAUDE.md) with one that matches this fork's scope.
- Add one script that builds the Rust core and generates the Xcode project.

## Capabilities

### New Capabilities
- `app-identity`: How the app presents itself (name, permission texts, credits) and the guarantee that it runs without Oura's proprietary models.

### Modified Capabilities

## Impact

- `apps/ios/OuraApp/project-ci.yml`, `apps/ios/OuraApp/Info.plist`, new `apps/ios/OuraApp/Local.xcconfig.example`, `.gitignore`
- User facing strings in `apps/ios/OuraApp/OuraApp.swift`, `Diagnostics.swift`, `RingSync.swift`, `HealthExport.swift`
- New `apps/ios/build_device.sh`
- `README.md`, `CLAUDE.md`
- No Rust, protocol or data format changes.

# Tasks

## 1. Fork and toolchain

- [x] 1.1 Confirm this clone is Bruno's `oura-reader` fork (see EXECUTE.md) and add `git remote add upstream https://github.com/Th0rgal/open_health.git` if missing; verify `git remote -v` lists `origin` as the fork and `upstream` as open_health.
- [x] 1.2 Install the toolchain: Xcode with command line tools, rustup with `rustup target add aarch64-apple-ios aarch64-apple-ios-sim`, and `brew install xcodegen`; verify `cargo --version`, `xcodegen --version` and `xcodebuild -version` all print versions.
- [x] 1.3 Run `apps/ios/build-xcframework.sh` from the repo root once, untouched; verify `apps/ios/OuraCore.xcframework` exists with `ios-arm64` and `ios-arm64-simulator` slices.

## 2. Identity

- [x] 2.1 In `apps/ios/OuraApp/project-ci.yml` set `bundleIdPrefix: work.bleite` and `PRODUCT_BUNDLE_IDENTIFIER: work.bleite.ourareader`, and delete the `DEVELOPMENT_TEAM` line; verify `git grep -n "BQ6Z84B8L5" -- apps/ios/OuraApp/project-ci.yml` prints nothing.
- [x] 2.2 In `apps/ios/OuraApp/Info.plist` set `CFBundleDisplayName` and `CFBundleName` to `Oura Reader` and rewrite the four usage descriptions to name Oura Reader in one sentence each; verify with `plutil -lint Info.plist` and a read of the four strings.
- [x] 2.3 Replace every user facing "Open Oura" in `OuraApp.swift`, `Diagnostics.swift`, `RingSync.swift` and `HealthExport.swift` with "Oura Reader"; verify `git grep -n "Open Oura" -- apps/ios/OuraApp` prints only test fixtures, if any.
- [x] 2.4 Change logger subsystems and dispatch queue labels from `md.thomas.openoura` to `work.bleite.ourareader`, and the Apple Health metadata prefix from `openoura.` to `ourareader.`; verify `git grep -n "md.thomas" -- apps/ios/OuraApp ':!apps/ios/OuraApp/project.yml'` prints nothing.
- [x] 2.5 Add a credits line to the build stamp view in `OuraApp.swift` ("Built on open_health and open_oura · MIT"); verify it renders in a SwiftUI preview or on the simulator at the bottom of the sync sheet.

## 3. Signing and build script

- [x] 3.1 Add `apps/ios/OuraApp/Local.xcconfig.example` with `DEVELOPMENT_TEAM = YOUR_TEAM_ID`, add `apps/ios/OuraApp/Local.xcconfig` to `.gitignore`, and reference it from `project-ci.yml` through `configFiles` for Debug and Release; verify `git check-ignore apps/ios/OuraApp/Local.xcconfig` succeeds.
- [x] 3.2 Add `apps/ios/build_device.sh`: runs `build-xcframework.sh`, fails with a clear message if `Local.xcconfig` is missing, then runs `xcodegen generate --spec project-ci.yml` inside `apps/ios/OuraApp`; verify it runs end to end and produces `OuraApp.xcodeproj`.
- [x] 3.3 Document the build in a "Build Oura Reader" section of `README.md` (toolchain, `Local.xcconfig`, `build_device.sh`, free vs paid Apple ID), plus credits to open_health and open_oura; verify a reader can follow it without other docs.

## 4. Fork scope docs

- [x] 4.1 Rewrite `CLAUDE.md` for this fork: iOS only, model free only, build with `project-ci.yml`, never commit keys or databases, OpenSpec changes live in `openspec/`; verify it no longer asks to keep the web dashboard in sync.

## 5. Integration

- [x] 5.1 Build and run the `OuraApp` scheme on the iOS simulator; verify the app launches to the empty pairing state with no crash and no sample data.
- [x] 5.2 Build and run on Bruno's iPhone with his team in `Local.xcconfig`; verify install succeeds, the Home Screen label reads "Oura Reader" and the Bluetooth prompt shows the new text. If signing fails on the HealthKit entitlement with a free team, remove it from `OuraApp.entitlements`, note it in `README.md`, and verify the install succeeds. (on ring: not needed, phone only)
- [x] 5.3 Inspect the built `.app` bundle; verify it contains no `.ptl`, `.pt`, `.bin` model files and no `oura.db`.

## Workflow follow-up

- Commit and push to `origin/main`.
- Archive with `openspec archive setup-oura-reader`.

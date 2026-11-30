# Oura Reader

A personal iPhone app that reads an Oura Gen3 ring directly over Bluetooth.
No Oura account, membership, API or cloud. Data stays on the phone unless you export it.

Oura Reader is a fork of [open_health](https://github.com/Th0rgal/open_health), which
builds on [open_oura](https://github.com/Th0rgal/open_oura) for the ring protocol,
decoders and algorithms. Both are MIT licensed, and so is this fork. Thanks to their
authors for the work that makes this possible.

This fork builds the **model free** app only: no libtorch and none of Oura's proprietary
model files. The planned work lives in [`openspec/changes/`](openspec/changes).

## Build Oura Reader

### 1. Toolchain (once)

- Xcode 16 or newer, opened once so it installs its command line tools.
- Rust via rustup, with the two iOS targets:

  ```sh
  brew install rustup xcodegen
  echo 'export PATH=/opt/homebrew/opt/rustup/bin:$PATH' >> ~/.zshrc   # Homebrew's rustup is keg-only
  exec zsh
  rustup default stable
  rustup target add aarch64-apple-ios aarch64-apple-ios-sim
  ```

- Check: `cargo --version`, `xcodegen --version` and `xcodebuild -version` all print versions.

### 2. Signing (once)

```sh
cp apps/ios/OuraApp/Local.xcconfig.example apps/ios/OuraApp/Local.xcconfig
```

Set `DEVELOPMENT_TEAM` in it to your Apple team id. Find it in Xcode under
Settings > Accounts (select the team), or as the `OU` of your "Apple Development"
certificate. `Local.xcconfig` is gitignored and must never be committed.

### 3. Build

```sh
apps/ios/build_device.sh
open apps/ios/OuraApp/OuraApp.xcodeproj
```

The script builds the Rust core into `apps/ios/OuraCore.xcframework` (device and
simulator slices) and generates the Xcode project from `project-ci.yml`. In Xcode pick
the `OuraApp` scheme and your iPhone, then Run. The first time, the phone asks you to
trust the developer: Settings > General > VPN & Device Management.

Re-run `build_device.sh` after changing Rust code or `project-ci.yml`. Never build from
`project.yml`: that is upstream's personal build with libtorch and Oura's models.

### Free or paid Apple ID

| | Free Apple ID (personal team) | Paid Apple Developer Program |
| --- | --- | --- |
| Install on your own iPhone | yes | yes |
| Install lasts | 7 days, then rebuild and reinstall | 1 year |
| Apple Health export (HealthKit) | may be refused; see below | yes |

The build stamp at the bottom of the sync sheet shows when the current install's signing
expires. Installing over the old app keeps your data and the ring key. Deleting the app
deletes your synced data, so back up the ring key when the app asks.

If signing fails on the HealthKit entitlement with a free team, remove
`com.apple.developer.healthkit` from `apps/ios/OuraApp/OuraApp.entitlements`. Apple Health
export is then off until you sign with a paid team. Everything else works.

### Staying current with upstream

```sh
git fetch upstream
git merge upstream/main
```

---

*Upstream's original README follows.*

## Open Health

Your health data, on your own devices.

A native iOS app and local web dashboard for Oura: sleep, activity, heart rate,
HRV and long-term trends. Built with SwiftUI and Rust, with direct Bluetooth sync
and on-device analysis.

<p align="center">
  <img src="docs/screenshots/overview.png" width="32%" alt="Daily overview with sleep, activity and vital trends" />
  <img src="docs/screenshots/sleep.png" width="32%" alt="Sleep report with sleep stages and overnight signals" />
  <img src="docs/screenshots/activity.png" width="32%" alt="Activity report with movement, steps and workouts" />
</p>

<p align="center"><sub>iOS · Overview, sleep and activity · Real data from a Ring 5, July 2026</sub></p>

The web dashboard also brings together local blood reports and DNA analysis.
Ring communication and portable algorithms are powered by
[open_oura](https://github.com/Th0rgal/open_oura).

## Get started

**iOS** — [Build with Xcode](apps/ios/TESTFLIGHT.md) or [Xcode Cloud](apps/ios/XCODE_CLOUD.md).

**Web** — Run locally, then open [localhost:8090](http://127.0.0.1:8090):

```sh
cargo run --release -p oura-cli -- dashboard
```

[Dashboard guide](dashboard/README.md) · [Algorithms](docs/algorithms/README.md) · [Architecture](docs/clients-web-and-ios.md)

MIT licensed. See [LICENSE](LICENSE).

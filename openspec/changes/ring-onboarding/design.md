# Design

## Context

Pairing already works from the phone: the pairing card in `OuraApp.swift` has a "Pair a factory reset ring" link that calls `RingSync.pair()`, which mints a key in Rust, installs it, saves it with `Keychain.saveKey` and drops the hex into the key field. `Keychain` (in `RingSync.swift`) stores a generic password with default accessibility, which is `kSecAttrAccessibleWhenUnlocked`, so any key read while the phone is locked fails. The app has the `bluetooth-central` background mode but no scheduled background tasks today, so the case that matters now is a sync that continues or reconnects after the screen locks; it also keeps the door open for scheduled background sync later.

Known reset methods for a Gen3 (from open_oura `docs/factory-reset.md`):
- The dock flip sequence (ring on dock ~2 s, flip upside down until blue, upright until red, upside down until magenta, upright until yellow, then wait for blinking blue). Verified upstream on a Ring 4 using the dock shared by Gen3 and Ring 4.
- The protocol reset needs a ring the phone is already bonded and authenticated with, so it does not help when leaving the Oura app.
- The Oura app's own factory reset option, if Bruno's app version offers one. Confirm before writing copy.

After a reset the ring accepts new bonds from any phone. Once a key is installed, phones that are not bonded get disconnected, so pair Oura Reader first, before anything else connects.

Simulator: all screens, Keychain and key parsing. Real ring: the end to end switch.

## Goals / Non-Goals

**Goals:**
- Nobody, including Bruno at 7am, can pair and lose the key without noticing.
- The switch happens in the right order.

**Non-Goals:**
- Resetting the ring from Oura Reader during onboarding.
- Syncing the key across devices or to iCloud.
- Visual polish (`redesign-ui` restyles these screens).

## Decisions

- **New `Onboarding.swift`** holds `SwitchChecklistView` and `KeyBackupView`. The "Pair a factory reset ring" link opens the checklist instead of pairing straight away. Checklist state is in memory only, so it starts fresh each time.
- **Key grouping**: 8 groups of 4 uppercase hex characters separated by spaces, SF Mono. Normalisation strips whitespace, `-` and `:` and lowercases before validation, in one helper used by both the field and `Keychain.saveKey`.
- **Backup screen** is a sheet with `.interactiveDismissDisabled(true)` until the confirmation toggle is on. Share uses `ShareLink` with the plain key text, so Bruno can save it to Passwords, Notes or a file.
- **Show key** uses `LocalAuthentication` with `.deviceOwnerAuthentication` (biometrics with passcode fallback). Needs `NSFaceIDUsageDescription` in `Info.plist`.
- **Keychain accessibility** becomes `kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly`, set on add. On launch, if the item exists with the old accessibility, save it again once so existing keys migrate. `ThisDeviceOnly` keeps it out of iCloud Keychain and encrypted backups, which is why the manual backup matters.

## Risks / Trade-offs

- **Dock flip not verified on a Gen3 upstream.** → Copy says it is the method for the Gen3 and Ring 4 dock and to stop and use the Oura app method if the LED colours do not match.
- **`ThisDeviceOnly` means a new phone needs the backed up key.** → That is the point of the backup screen; the copy says so.
- **Checklist items are honour based.** The app cannot check the Oura app's sync state. → Fine for a personal app.

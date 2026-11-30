# Proposal

## Why

Moving the ring from the Oura app to Oura Reader means a factory reset, and after that the 16 byte key Oura Reader creates is the only way into the ring: lose it and the only way back is another reset, which erases anything not yet synced. Upstream shows the new key in a text field with one line of advice, which is too easy to miss for something this important.

## What Changes

- A short switch checklist before pairing a reset ring: sync in the Oura app, request the Membership Hub export, factory reset the ring, put it on the charger next to the phone.
- A plain explanation of what the reset does and does not erase, with the reset methods that apply to a Gen3.
- A key backup screen right after pairing: the key in readable groups, Copy and Share, and a confirmation before it closes.
- "Show key" in the sync sheet, behind Face ID or the passcode, to find the key again later.
- The pasted key field accepts the key in the grouped form it was shown in.
- The key stays readable while the phone is locked after first unlock, so a sync can finish with the screen off, and it never leaves this device.

## Capabilities

### New Capabilities
- `ring-onboarding`: Moving a ring from the Oura app to Oura Reader, and how the ring key is created, backed up, shown and protected.

### Modified Capabilities

## Impact

- `apps/ios/OuraApp/OuraApp.swift` (pairing card and sync sheet), new `apps/ios/OuraApp/Onboarding.swift`
- `apps/ios/OuraApp/RingSync.swift` (`Keychain` accessibility, key normalisation)
- `apps/ios/OuraApp/Info.plist` (`NSFaceIDUsageDescription`)
- Depends on `setup-oura-reader` and `enable-ring-measurements`.

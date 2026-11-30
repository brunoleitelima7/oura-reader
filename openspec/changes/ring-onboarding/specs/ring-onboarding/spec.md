# Spec Delta

## Purpose

Covers moving a ring from the official Oura app to Oura Reader, and the full life of the ring key: creating it, backing it up, finding it again and keeping it private.

## ADDED Requirements

### Requirement: Switch checklist
Before the app pairs a factory reset ring, it SHALL show an ordered checklist: sync the ring in the Oura app, request the data export from the Oura Membership Hub, factory reset the ring, and place the ring on its charger next to the phone. Pairing SHALL only start after the user marks every item done.

#### Scenario: Items not done
- **WHEN** the user opens the checklist and has not marked every item
- **THEN** the pair button is disabled and says which items are left

#### Scenario: All items done
- **WHEN** the user marks all four items
- **THEN** the pair button is enabled and starts pairing

### Requirement: Reset consequences explained
The checklist SHALL explain, before the reset item, that after the reset the Oura app can no longer connect to the ring unless it is reset again, that anything not yet synced to Oura is erased from the ring, and that history already in the Oura account stays there and can be exported. The app MUST NOT reset the ring as part of this flow.

#### Scenario: Reading the reset item
- **WHEN** the user expands the reset item
- **THEN** it shows the consequences and the reset methods that apply to a Gen3 ring, and offers no button that resets the ring

### Requirement: Key backup after pairing
When pairing creates a new key, the app SHALL show a backup screen with the key split into readable groups, a Copy action, a Share action, and a confirmation that the key was saved. The screen MUST NOT close until the user confirms.

#### Scenario: New key created
- **WHEN** pairing succeeds with a newly created key
- **THEN** the backup screen appears with the key, Copy, Share and an "I saved it" confirmation

#### Scenario: Dismiss attempt
- **WHEN** the user swipes the backup screen down before confirming
- **THEN** the screen stays and repeats that the key cannot be read back from the ring

### Requirement: Show key later
The app SHALL let the user view and copy the saved key again from the sync sheet after passing Face ID, Touch ID or the device passcode.

#### Scenario: Authenticated
- **WHEN** the user taps "Show key" and passes device authentication
- **THEN** the key appears in the same grouped form with Copy

#### Scenario: Authentication fails
- **WHEN** device authentication fails or is cancelled
- **THEN** the key is not shown

### Requirement: Key entry accepts the shown form
The key field SHALL accept the key typed or pasted with or without the spaces or separators used in the grouped display, and upper or lower case.

#### Scenario: Pasting the grouped key
- **WHEN** the user pastes the key exactly as the backup screen showed it
- **THEN** the app accepts it as a valid 32 character key

### Requirement: Key stays private
The key MUST be stored only in the iOS Keychain on this device, MUST stay readable while the phone is locked after the first unlock since restart (so a sync can continue or reconnect with the screen locked), and MUST NOT appear in logs, diagnostics, raw data exports, day exports, research exports or app backups.

#### Scenario: Diagnostics export
- **WHEN** the user exports diagnostics after pairing and syncing
- **THEN** the exported file does not contain the key in any form

#### Scenario: Phone locks during a sync
- **WHEN** a sync starts with the phone unlocked and the phone locks before it finishes
- **THEN** the sync still completes, including any reconnect that needs the key

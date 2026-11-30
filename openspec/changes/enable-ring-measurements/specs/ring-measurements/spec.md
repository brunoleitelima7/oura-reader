# Spec Delta

## Purpose

Defines which continuous measurements the ring is set to record when Oura Reader owns it, and how the user can check and restore those settings.

## ADDED Requirements

### Requirement: Measurements on after pairing
After the app installs a key on a factory reset ring and the ring accepts that key, the app SHALL set daytime heart rate and SpO2 measurement on the ring to automatic in the same connection.

#### Scenario: Ring accepts both settings
- **WHEN** pairing succeeds and the ring accepts both measurement settings
- **THEN** pairing is reported as successful and the diagnostics log records both measurements as turned on

#### Scenario: Ring refuses a setting
- **WHEN** pairing succeeds but the ring refuses or does not answer one of the measurement settings
- **THEN** pairing is still reported as successful, the saved key is kept, and the diagnostics log records which setting failed

### Requirement: Turn on measurements action
The app SHALL offer an action that connects to the paired ring with the saved key, sets daytime heart rate and SpO2 to automatic, then reads back and shows the current mode of each.

#### Scenario: Paired ring nearby
- **WHEN** the user runs the action with a saved key and the ring in range
- **THEN** the app shows daytime heart rate and SpO2 each with its current mode as read from the ring

#### Scenario: No saved key
- **WHEN** no key is saved on the phone
- **THEN** the action is disabled and says the ring needs to be paired first

#### Scenario: Ring out of range
- **WHEN** the ring cannot be found within the normal scan time
- **THEN** the app says the ring was not found, changes nothing, and the action can be retried

### Requirement: Measurement changes are never destructive
Setting measurements, during pairing or from the action, MUST NOT erase data on the ring, change its key, reset it, or start a firmware update.

#### Scenario: Event history survives
- **WHEN** the action runs on a ring that has events not yet synced
- **THEN** the next sync still downloads those events

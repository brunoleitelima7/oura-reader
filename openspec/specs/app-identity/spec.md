# app-identity Specification

## Purpose

Defines how Oura Reader identifies itself to the user and to iOS, and guarantees it works fully without Oura's proprietary model files.

## Requirements

### Requirement: App name
The app SHALL appear as "Oura Reader" on the Home Screen, in Settings, in the app's own header and in every user facing string that names the app.

#### Scenario: Home Screen label
- **WHEN** the app is installed on an iPhone
- **THEN** the Home Screen label reads "Oura Reader"

#### Scenario: No upstream name left in the UI
- **WHEN** a user walks through the main screen, the sync sheet, diagnostics and an exported diagnostics file
- **THEN** none of them shows the name "Open Oura"

### Requirement: Permission explanations
Every iOS permission prompt the app triggers SHALL name Oura Reader and say in one sentence what the data is used for.

#### Scenario: Bluetooth prompt
- **WHEN** the app asks for Bluetooth access for the first time
- **THEN** the prompt says Oura Reader connects to the ring to read health data on the phone

#### Scenario: Apple Health prompt
- **WHEN** the user starts an Apple Health export for the first time
- **THEN** the prompt names Oura Reader and states that it only writes data the user chose to export

### Requirement: Runs without proprietary models
The app MUST build, install and run all of its features without any Oura proprietary model file, model runtime or bundled sample database.

#### Scenario: Clean checkout build
- **WHEN** the repo is cloned fresh and built with the documented steps
- **THEN** the build succeeds and the installed app contains no model files and no bundled database

#### Scenario: First launch with no data
- **WHEN** the app launches on a phone that has never synced a ring
- **THEN** it shows an empty state that leads to pairing, and does not crash or show sample data

### Requirement: Credits
The app SHALL credit open_health and open_oura as the projects it is built on, with their MIT license, in a place the user can find without leaving the app.

#### Scenario: Credits visible
- **WHEN** the user opens the build information shown at the bottom of the sync sheet
- **THEN** it names open_health and open_oura and says both are MIT licensed

# Spec Delta

## Purpose

Defines the screens of Oura Reader, what each shows from the ring data, how the user moves between them and across days, and how each behaves when data is missing or old.

## ADDED Requirements

### Requirement: Today screen
The app SHALL open on a Today screen showing the one line daily digest, last night at a glance (time asleep, bed and wake times, sleep stages when available), today's activity so far (steps and active calories), and the latest HRV, resting heart rate, skin temperature and SpO2, each compared with the personal baseline when one exists.

#### Scenario: Normal morning
- **WHEN** the app opens after a sync that included last night
- **THEN** Today shows last night, today's activity so far and the four vitals with their baseline comparison

### Requirement: Night screen
The app SHALL provide a Night screen for any synced night showing bed and wake times, time asleep and in bed, sleep stages and their share when available, and overnight heart rate, HRV, skin temperature and movement.

#### Scenario: Opening a night
- **WHEN** the user opens last night from Today
- **THEN** the Night screen shows that night's timing, stages when available and the overnight signals

### Requirement: Day screen
The app SHALL provide a Day screen for any synced day showing the activity profile across the day, steps, active and total calories and distance.

#### Scenario: Opening a day
- **WHEN** the user opens today's activity from Today
- **THEN** the Day screen shows the activity profile and the day's totals

### Requirement: Trends screen
The app SHALL provide a Trends screen showing HRV, resting heart rate, skin temperature, SpO2 and time asleep over 7, 30 and 90 days, each with its personal baseline when one exists.

#### Scenario: Changing the range
- **WHEN** the user switches a trend from 7 to 90 days
- **THEN** the chart and its summary values update to the 90 day range

### Requirement: Ring screen
The app SHALL provide a Ring screen with the ring's serial and firmware, last sync time, a sync action, and entry points to measurements, the ring key, profile, history import, diagnostics, raw data and factory reset.

#### Scenario: Syncing from the Ring screen
- **WHEN** the user starts a sync from the Ring screen
- **THEN** progress is shown and the last sync time updates when it finishes

### Requirement: Moving between screens and days
Today, Trends and Ring SHALL be reachable from anywhere in one tap. Night and Day SHALL let the user step to the previous and next available night or day.

#### Scenario: Stepping back a night
- **WHEN** the user is on a Night screen and steps to the previous night
- **THEN** the previous synced night is shown, skipping dates with no data

### Requirement: Data states
Every screen SHALL handle four states: never synced (explains and leads to pairing), syncing (shows progress without hiding existing data), stale (shows how long since the last sync when it is more than 24 hours), and partial (a night or day missing some metrics).

#### Scenario: Never synced
- **WHEN** the app has no ring data
- **THEN** Today explains what is missing and leads to the Ring screen to pair

#### Scenario: Stale data
- **WHEN** the last sync is more than 24 hours old
- **THEN** Today says how long ago the last sync was and offers to sync

### Requirement: Missing values are never zero
A metric that has no value SHALL be shown as missing, with a short reason when one is known, and MUST NOT be shown as zero or as an empty chart that looks like real data.

#### Scenario: Night without stages
- **WHEN** a night has heart rate data but no sleep stages
- **THEN** the Night screen shows the signals and says stages are not available for that night, with no empty stage chart

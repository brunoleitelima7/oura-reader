# Spec Delta

## Purpose

Lets Bruno bring his Oura account history into Oura Reader from the official export file so trends cover the time before the ring moved to the app.

## ADDED Requirements

### Requirement: Import from a file
The app SHALL import the CSV files from an Oura Membership Hub export chosen in the Files app. When the user picks the zip itself, the app SHALL explain how to unzip it in Files and pick the CSV instead.

#### Scenario: CSV selected
- **WHEN** the user picks the export's daily CSV
- **THEN** the app reads it and continues to the preview

#### Scenario: Zip selected
- **WHEN** the user picks the export zip
- **THEN** the app explains that tapping the zip in Files unzips it, asks for the CSV, and saves nothing

#### Scenario: Unsupported file
- **WHEN** the user picks a file that is not an Oura export
- **THEN** the app says the file was not recognised and saves nothing

### Requirement: Preview before saving
Before saving anything, the app SHALL show the date range, the number of days, the metrics it recognised and the columns it will skip, with Import and Cancel.

#### Scenario: Cancel
- **WHEN** the user cancels from the preview
- **THEN** nothing is saved and existing imported data is unchanged

### Requirement: Importing again updates instead of duplicating
Importing an export that overlaps days already imported SHALL replace those days with the newer values and add new days, leaving exactly one imported record per day.

#### Scenario: Same export twice
- **WHEN** the same export is imported twice
- **THEN** the number of imported days is the same after the second import

### Requirement: Separate from ring data
Imported values MUST be stored apart from ring data and MUST NOT change any value computed from the ring. On a day that has both, trends SHALL use the ring value.

#### Scenario: Overlapping day
- **WHEN** a day exists in both the export and the ring data
- **THEN** trends show the ring value for that day and the import leaves the ring value untouched

### Requirement: Imported data is labelled
Trends SHALL mark imported days so they are visually distinct from ring days and labelled as coming from the Oura export. Oura's historic scores SHALL be shown only as Oura scores and never combined with scores Oura Reader computes.

#### Scenario: Trend spanning both sources
- **WHEN** the user views a trend that covers days before and after the switch
- **THEN** the imported part is styled differently and a label says it comes from the Oura export

### Requirement: Remove imported data
The app SHALL offer one action that deletes all imported data after a confirmation.

#### Scenario: Delete
- **WHEN** the user confirms deletion
- **THEN** all imported days are gone, trends show ring data only, and ring data is unchanged

### Requirement: Import stays on the phone
Importing, storing and showing imported data MUST NOT use the network.

#### Scenario: Airplane mode
- **WHEN** the phone is in airplane mode
- **THEN** import, preview, trends and deletion all work

# Spec Delta

## Purpose

Defines Oura Reader's visual language as one token set that mirrors Bruno's Figma variables and the accessibility rules every screen follows.

## ADDED Requirements

### Requirement: One token source
Every color, font, spacing, corner radius and animation timing on screen SHALL come from one token set. Views MUST NOT contain literal color values, font sizes or spacing numbers.

#### Scenario: Changing a token
- **WHEN** a single color token value is changed
- **THEN** every screen that uses it updates and no screen keeps the old value

#### Scenario: Literal check
- **WHEN** the token check script runs over the screen files
- **THEN** it reports no literal colors, font sizes or spacing numbers outside the token set

### Requirement: Tokens mirror Figma
Token names and values SHALL match the variables in Bruno's Figma file, so a variable changed in Figma maps to exactly one token change in the app.

#### Scenario: Comparing with Figma
- **WHEN** the token set is compared with the Figma variables
- **THEN** every Figma variable used by the app's frames has a token with the same name and value, for both light and dark

### Requirement: Light and dark
Every color token SHALL define a light and a dark value, and the app SHALL follow the system appearance.

#### Scenario: Switching appearance
- **WHEN** the system switches between light and dark
- **THEN** every screen switches with no unreadable text or invisible chart

### Requirement: Readable at every text size
All text SHALL scale with Dynamic Type up to the largest accessibility size without cutting off numbers or overlapping content.

#### Scenario: Largest accessibility size
- **WHEN** the text size is set to the largest accessibility size
- **THEN** every value on every screen is fully readable, with layouts stacking or scrolling instead of truncating

### Requirement: Accessible charts and motion
Every chart SHALL have a VoiceOver description of what it shows and its key values. Animations SHALL be replaced by simple fades or removed when Reduce Motion is on. Text and essential chart marks SHALL meet a 4.5:1 contrast ratio against their background.

#### Scenario: VoiceOver on a chart
- **WHEN** VoiceOver focuses the overnight heart rate chart
- **THEN** it reads the night, the lowest and average heart rate, and the time of the lowest

#### Scenario: Reduce Motion
- **WHEN** Reduce Motion is on and the user opens any screen
- **THEN** no element slides, scales or loops

 # My Workdays – Complete Functionality Documentation for Flutter Rebuild

**App Name:** My Workdays  
**Current Platform:** Godot 4.6 (GDScript)  
**Target Platform:** Flutter  
**Version:** 1.0.0

This document describes all functionality of the My Workdays app so it can be faithfully recreated in Flutter.

---

## Table of Contents

1. [App Purpose & Overview](#1-app-purpose--overview)
2. [Screens & Views](#2-screens--views)
3. [User Flows & Onboarding](#3-user-flows--onboarding)
4. [Data Models & Storage](#4-data-models--storage)
5. [Salary (Payslip) Calculation](#5-salary-payslip-calculation)
6. [Localization](#6-localization)
7. [Theme & Display](#7-theme--display)
8. [Validation Rules](#8-validation-rules)
9. [Configuration & Technical Notes](#9-configuration--technical-notes)
10. [Flutter Implementation Hints](#10-flutter-implementation-hints)

---

## 1. App Purpose & Overview

My Workdays is a work time tracking and salary calculation app designed for Danish wage workers. It allows users to:

- Log work entries (date, start time, end time, optional note)
- Configure hourly wage, tax, personal allowance (fradrag), and supplements (evening, night, Saturday, Sunday)
- View a Danish-style payslip (lønseddel) with gross salary, ATP, AM-bidrag (8%), fradrag, income tax, and net salary

Data is stored locally; the app works offline.

---

## 2. Screens & Views

### 2.1 Screen List

| Screen | Purpose |
|--------|---------|
| **Language Selection** | Choose app language (EN/DA); first-run or from Settings |
| **Name Entry** | Enter user name (first-time setup) |
| **Home** | Main screen with work entries list and “Add entry” button |
| **Add Work Entry** | Add or edit a work entry (date, start time, end time, note) |
| **Wages** | Configure wage settings and supplements |
| **Salary** | View payslip (calculated from entries + wages) |
| **Settings** | Language and theme selection |

### 2.2 Navigation

- **Bottom nav bar:** Home | Wages | Salary
- **Settings:** Accessible from top-right on any main screen (Home, Wages, Salary); returns to the screen user came from
- **Add Work Entry:** Full-screen; reached from Home via “Add entry” or Edit on an entry

### 2.3 Popups

| Popup | Purpose |
|-------|---------|
| **Confirmation** | Yes/No confirmation with optional warning style (e.g. “Delete all”) |
| **Date Picker** | Month calendar grid, weekday headers, previous/next month, “Today” |
| **Time Picker** | Hour and minute inputs with optional min/max constraints |

---

## 3. User Flows & Onboarding

### 3.1 First Launch (No Save Data)

1. **Language Selection** → User picks English or Danish → Continue
2. **Name Entry** → User enters name (validated) → Continue
3. **Home** → App opens to main screen

### 3.2 Returning User (Has Save Data)

- If `language` empty → Language Selection
- Else if `name` empty → Name Entry
- Else → Home

### 3.3 Settings Flow

- User goes to Settings → Can change Language or Theme
- Changing language opens Language Selection; after picking, returns to Settings
- Changing theme applies immediately; “Go back” returns to Home, Wages, or Salary (whichever screen user came from)

### 3.4 Work Entry Flow

- **Add:** Home → Add entry → Fill date/time/note → Save → Back to Home
- **Edit:** Home → Tap edit on entry → Pre-filled form → Save or Delete → Back to Home
- **Delete All:** Home → Delete all → Confirmation popup → On confirm, all entries cleared

---

## 4. Data Models & Storage

### 4.1 Save Data Structure

```json
{
  "name": "",
  "language": "",
  "work_entries": [],
  "hourly_wage": 0.0,
  "tax_percentage": 0.0,
  "personal_allowance": 0.0,
  "evening_wage": 0.0,
  "evening_window_start": { "hour": 18, "minute": 0 },
  "evening_window_end": { "hour": 22, "minute": 0 },
  "night_wage": 0.0,
  "night_window_start": { "hour": 22, "minute": 0 },
  "night_window_end": { "hour": 6, "minute": 0 },
  "saturday_wage": 0.0,
  "saturday_window_start": { "hour": 0, "minute": 0 },
  "saturday_window_end": { "hour": 23, "minute": 59 },
  "sunday_wage": 0.0,
  "sunday_window_start": { "hour": 0, "minute": 0 },
  "sunday_window_end": { "hour": 23, "minute": 59 },
  "theme": "light"
}
```

### 4.2 Work Entry Structure

```json
{
  "date": { "year": 2026, "month": 3, "day": 8 },
  "start_time": { "hour": 8, "minute": 0 },
  "end_time": { "hour": 16, "minute": 0 },
  "note": "Optional note text"
}
```

### 4.3 Default Values

| Field | Default |
|-------|---------|
| `hourly_wage`, `tax_percentage`, `personal_allowance` | 0.0 |
| `evening_window_start` | 18:00 |
| `evening_window_end` | 22:00 |
| `night_window_start` | 22:00 |
| `night_window_end` | 06:00 |
| `saturday_window_start` | 00:00 |
| `saturday_window_end` | 23:59 |
| `sunday_window_start` | 00:00 |
| `sunday_window_end` | 23:59 |
| `theme` | "light" |

### 4.4 Storage

- **Path (conceptually):** `user://save_data/save_data.json` (Godot)
- **Flutter equivalent:** Use `path_provider` + `getApplicationDocumentsDirectory()` or similar; store as `save_data/save_data.json`
- **Format:** JSON
- **Persistence:** Save after every mutation (add/remove/update work entry, save wages, save theme, etc.)

---

## 5. Salary (Payslip) Calculation

The salary screen shows a Danish-style payslip (lønseddel). All calculations are done client-side from work entries and wage settings.

### 5.1 Overview

1. Compute gross salary from work entries and wage/supplement settings
2. Subtract ATP (Arbejdsmarkedets Tillægspension)
3. Compute AM-bidrag (8% of amount after ATP)
4. Apply personal allowance (fradrag)
5. Compute income tax on taxable amount
6. Net = Gross − ATP − AM-bidrag − income tax

### 5.2 Gross Salary Components

- **Normal hours:** Total shift hours × hourly wage
- **Evening supplement:** Overlap (minutes) of shift with evening window × evening_wage (kr/h)
- **Night supplement:** Overlap (minutes) of shift with night window × night_wage (kr/h)
- **Saturday supplement:** Overlap (minutes) of shift with Saturday window on Saturdays × saturday_wage (kr/h)
- **Sunday supplement:** Overlap (minutes) of shift with Sunday window on Sundays × sunday_wage (kr/h)

### 5.3 Time Window Logic

- Each supplement has `{ hour, minute }` start and end
- Window is `[start, end)`; if `end < start`, window crosses midnight (e.g. night 22:00–06:00)
- **Overlap calculation:** Convert shift and window to minutes; handle overnight shifts by splitting at midnight
- **Weekend supplements:** Use **calendar date** of the work entry. For overnight shifts, split into “before midnight” (entry date) and “after midnight” (next day)

### 5.4 ATP (Arbejdsmarkedets Tillægspension)

For “private månedslønnede” (simplified model):

| Total hours | ATP amount |
|-------------|------------|
| ≥ 117 h | 99 kr |
| ≥ 78 h | 66 kr |
| ≥ 39 h | 33 kr |
| &lt; 39 h | 0 kr |

### 5.5 Calculation Steps

```
gross = base_pay + evening_pay + night_pay + saturday_pay + sunday_pay
salary_after_atp = gross - atp
am_bidrag = salary_after_atp × 0.08
taxable_before_fradrag = salary_after_atp - am_bidrag
a_skat_basis = max(0, taxable_before_fradrag - personal_allowance)
skat = a_skat_basis × (tax_percentage / 100)
net = gross - atp - am_bidrag - skat
```

### 5.6 Empty State

- If no work entries **or** `hourly_wage` is 0: show message:  
  “Add work entries and set your hourly wage in Wages to see your salary.”
- Otherwise show full payslip with wage rows and deduction steps

### 5.7 Wage Rows Display

- Rows for: Normal hours, Evening, Night, Saturday, Sunday
- Each row: Type | Hours | Rate (kr/h) | Amount
- Hide row if amount and hours are both 0
- Show gross total, then step-by-step: Gross → −ATP → After ATP → −AM-bidrag → After AM → −Fradrag → Taxable → −Skat → Net

---

## 6. Localization

### 6.1 Supported Locales

- **en** – English  
- **da** – Danish

### 6.2 Number Formatting

- **Danish:** Thousands separator `.`, decimal separator `,` (e.g. 11.456,88)
- **English:** Thousands separator `,`, decimal separator `.` (e.g. 11,456.88)
- Use locale-aware formatting for all numeric displays (wages, hours, amounts)
- Use locale-aware parsing for numeric inputs (wages screen)

### 6.3 Translation Keys

All user-facing strings use translation keys. See `assets/localization/translations.csv` for the full list. Key groups:

- `CHOOSE_LANGUAGE`, `LANGUAGE_*`, `CONTINUE_BUTTON`, `APP_NAME`
- `NAME_ENTRY_TITLE`, `NAME_PROMPT_LABEL`, `WELCOME_TO_USER`
- `ADD_WORK_ENTRY`, `ADD_ENTRY_BUTTON`, `DATE_*`, `START_TIME_*`, `END_TIME_*`, `NOTE_*`
- `DELETE`, `DELETE_ALL_ENTRIES_*`, `CONFIRM_BUTTON`, `CANCEL_BUTTON`
- `ENTRIES_COL_*`, `DATE_TODAY`, `DATE_PREV_MONTH`, `DATE_NEXT_MONTH`, `DATE_WEEKDAY_*`
- `SAVE_ENTRY_BUTTON`, `DATE_MONTH_*`, `DATE_MONTH_SHORT_*`
- `WAGES_*`, `NAV_*`, `SALARY_*`, `SETTINGS_*`, `GO_BACK`

Placeholders:

- `{app_name}`, `{name}`, `{percent}`

---

## 7. Theme & Display

### 7.1 Themes

- **Light** – Default
- **Dark**
- Stored in `SaveData.theme`; applied on app start and when user changes theme

### 7.2 Display

- Target resolution: 720×1080 (portrait)
- If height &lt; 1280: fallback 540×960
- Safe area margins for notch/rounded corners
- Mobile: handle virtual keyboard (e.g. spacer when input focused)

### 7.3 Nav Bar

- Different styles for selected vs unselected tab
- Colors adjusted per theme (light/dark)

---

## 8. Validation Rules

### 8.1 Name (Name Entry)

- Allowed: letters, spaces, hyphens, apostrophes
- Regex pattern: `^[a-zA-ZæøåÆØÅ\s\-']+$` (adjust for your regex engine)
- Continue enabled only when valid

### 8.2 Add/Edit Work Entry

- **Start time** must be before **end time** (or end can be next day for overnight)
- Date: any valid date (typically via date picker)
- Note: optional, no length limit enforced
- Save valid only when start &lt; end (or overnight logic allows it)

### 8.3 Wages Screen

- **Hourly wage:** ≥ 0
- **Tax %:** 0–100 (clamped)
- **Personal allowance:** ≥ 0
- **Supplements:** ≥ 0
- Time windows: valid `{ hour, minute }` (hour 0–23, minute 0–59)

---

## 9. Configuration & Technical Notes

### 9.1 Project Settings (conceptual)

- App name: `My Workdays`
- Version: `1.0.0`
- Stretch mode: canvas_items, expand
- Orientation: portrait

### 9.2 Work Entry Add vs Edit Mode

- **Add:** Date defaults to today, start 08:00, end 16:00, empty note; no Delete button; Cancel visible
- **Edit:** Form pre-filled; Delete button visible; Cancel hidden (use back/close instead)

### 9.3 Date Display

- Short format for list: e.g. “8. mar” (day + short month)
- Long format for picker: full month name, weekday names
- Use locale for month/weekday names

### 9.4 Note Indicator

- In work entries list: show an indicator (e.g. icon) when entry has a non-empty note

---

## 10. Flutter Implementation Hints

| Godot Concept | Flutter Equivalent |
|---------------|-------------------|
| `ScreenManager.change_screen` | Navigator / GoRouter with routes and optional params |
| `SaveData` singleton | Provider / Riverpod / Bloc for app state |
| `ThemeManager` | `ThemeData` (light/dark) in `MaterialApp` |
| `FileHandler` | `path_provider` + `File` + JSON encode/decode |
| `LocaleUtils` | `intl.NumberFormat` with `da` / `en` locale |
| `tr()` | `AppLocalizations` or `intl` with ARB files |
| Date Picker | `showDatePicker` or custom calendar |
| Time Picker | `showTimePicker` or custom hour/minute inputs |
| Confirmation | `showDialog` with `AlertDialog` |

### Suggested Packages

- **State:** `provider`, `riverpod`, or `bloc`
- **Routing:** `go_router`
- **Storage:** `path_provider`, `shared_preferences` (or file-based JSON)
- **Localization:** `flutter_localizations`, `intl`, `easy_localization` or ARB files
- **Number formatting:** `intl`

---

## Appendix: Translation Keys Reference

Below is a condensed list of translation keys. Use `translations.csv` for exact strings and placeholders.

```
APP_NAME, CHOOSE_LANGUAGE, LANGUAGE, LANGUAGE_ENGLISH, LANGUAGE_DANISH
CONTINUE_BUTTON
NAME_ENTRY_TITLE, NAME_PROMPT_LABEL, WELCOME_TO_USER
ADD_WORK_ENTRY, ADD_ENTRY_BUTTON, DATE_LABEL, START_TIME_LABEL, END_TIME_LABEL
NOTE_LABEL, NOTE_PLACEHOLDER, SAVE_ENTRY_BUTTON, DELETE, DELETE_ALL_ENTRIES_*
CONFIRM_BUTTON, CANCEL_BUTTON, ENTRIES_COL_DATE, ENTRIES_COL_START, ENTRIES_COL_END, ENTRIES_COL_NOTE
DATE_TODAY, DATE_PREV_MONTH, DATE_NEXT_MONTH, DATE_WEEKDAY_*, DATE_MONTH_*, DATE_MONTH_SHORT_*
TIME_PICKER_OK, TIME_PICKER_HOUR, TIME_PICKER_MINUTE
WAGES_*, NAV_HOME, NAV_WAGES, NAV_SALARY
SALARY_* (all salary-related keys)
SETTINGS_TITLE, SETTINGS_LANGUAGE, SETTINGS_THEME, SETTINGS_THEME_LIGHT, SETTINGS_THEME_DARK
GO_BACK, WAGES_HOME_BUTTON_TOOLTIP
```

---

*Document generated from My Workdays Godot client codebase for Flutter rebuild reference.*

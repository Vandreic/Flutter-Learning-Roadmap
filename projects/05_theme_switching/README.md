# Project 5: Theme Switching

**Difficulty:** Easy

## 🎯 What to Build

Extend a basic app (e.g. from Project 4) with a Settings screen (icon in app bar). Add a toggle or dropdown for light/dark theme. The selected theme should persist across app restarts. Use `shared_preferences` or similar for storage.

> **Note:** You will learn persistence in Project 6. For now, you can use in-memory state and add persistence when you do Project 6, or add `shared_preferences` now.

### 📋 Checklist

- [ ] Add a Settings screen accessible from the app bar
- [ ] Add a light/dark theme toggle or dropdown
- [ ] Use `ThemeData` with `MaterialApp.theme` and `MaterialApp.darkTheme`
- [ ] Persist the selected theme across app restarts (or add in Project 6)
- [ ] Understand `ThemeMode` (.light, .dark, .system)

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `ThemeData` | Defines colors, typography, etc. |
| `MaterialApp.theme` and `MaterialApp.darkTheme` | Light and dark themes |
| `ThemeMode` | `.light`, `.dark`, or `.system` |
| Reading and writing a simple preference | Persist theme (e.g. "light"/"dark" string) |

## 🏗️ Why This Matters

Section 7.1: Light and dark themes stored in `SaveData.theme`. Section 2.2: Settings accessible from main screens in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [ThemeData](https://api.flutter.dev/flutter/material/ThemeData-class.html) | API reference |
| [MaterialApp theme](https://api.flutter.dev/flutter/material/MaterialApp/theme.html) | API reference |

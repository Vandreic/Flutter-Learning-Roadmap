# Project 13: State Management

**Difficulty:** Medium

## 🎯 What to Build

An app with **shared state** (e.g. entries list, theme preference):

- When the user changes state (add entry, change theme), the UI updates automatically
- State changes trigger a save to storage
- Single source of truth for data across the app

### 📋 Checklist

- [ ] Add `provider` or `riverpod` for app state
- [ ] Create a single source of truth for entries and theme
- [ ] UI updates automatically when state changes
- [ ] Save to storage on every state mutation
- [ ] Understand the SaveData pattern from the spec

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `provider` or `riverpod` | Central app state, reactive updates |
| Singleton-like app state | SaveData pattern |
| Reactive updates | UI rebuilds when state changes |
| Coupling state to persistence | Save on mutation |

## 🏗️ Why This Matters

Section 10 (FLUTTER_REBUILD.md): SaveData equivalent. Section 4: Single source of truth for work entries, wages, theme, language. Section 4.4: Save after every mutation in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [Simple app state management](https://docs.flutter.dev/data-and-backend/state-mgmt/simple) | Flutter docs |
| [provider on pub.dev](https://pub.dev/packages/provider) | Package (add with `flutter pub add provider`) |

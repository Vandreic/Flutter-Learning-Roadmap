# Project 6: Local Persistence

**Difficulty:** Easy

## 🎯 What to Build

Save and load a **name** and **theme** (light/dark). When the user changes either, persist it. On app restart, the saved values should be restored. Verify persistence by closing the app and reopening.

### 📋 Checklist

- [ ] Save name and theme when the user changes them
- [ ] Load saved data on app startup
- [ ] Use `shared_preferences` or path_provider + JSON
- [ ] Verify persistence by restarting the app
- [ ] Handle async load/save with `async`/`await`

### Storage Options

| Option | Best for | Pros | Cons |
|--------|----------|------|------|
| **shared_preferences** | Simple settings (theme, language) | Easy, key-value | Not for lists/objects |
| **path_provider + JSON** | Full save data (work entries, wages) | Flexible | Manual serialization |
| **Hive** or **Isar** | Work entries, structured data | Fast, typed | Extra dependency |

**Recommendation:** Use `shared_preferences` for theme/language, and `path_provider` + JSON or Hive for work entries and wages.

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `shared_preferences` | Simple key-value storage for strings, ints, bools |
| `path_provider` + `File` + `dart:convert` | Read/write JSON files |
| Loading data on app startup | Restore saved state |
| Saving data when it changes | Persist on mutation |
| `async`/`await` | Asynchronous file/preference access |

## 🏗️ Why This Matters

Section 4.4: Save after every mutation. The spec uses JSON in `save_data/save_data.json`; you can use that or Hive for work entries in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [shared_preferences](https://pub.dev/packages/shared_preferences) | Package |
| [path_provider](https://pub.dev/packages/path_provider) | Package |
| [dart:convert](https://api.dart.dev/stable/dart-convert/dart-convert-library.html) | API reference |

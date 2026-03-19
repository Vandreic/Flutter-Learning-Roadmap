# Project 14: Localization

**Difficulty:** Medium

## 🎯 What to Build

An app with full localization:

- **Language selector** — English / Danish
- All visible strings translated
- Numbers (currency, decimals) formatted according to the selected locale (e.g. Danish: 11.456,88 vs English: 11,456.88)
- Persist the user's language choice across restarts

### 📋 Checklist

- [ ] Add a language selector (English / Danish)
- [ ] Translate all visible strings
- [ ] Use `NumberFormat` with `da` and `en` locales for numbers
- [ ] Persist language choice across app restarts
- [ ] Configure `flutter_localizations` and `MaterialApp.localizationsDelegates`

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `flutter_localizations` | Built-in localization support |
| `MaterialApp.localizationsDelegates` | Registers localization delegates |
| ARB files or `intl` package | Translations and message formatting |
| `NumberFormat` with `da` and `en` | Locale-aware number formatting |
| Switching locale and persisting choice | Store and restore user preference |

## 🏗️ Why This Matters

**Section 6 (FLUTTER_REBUILD.md):** Full localization. **Section 6.2:** Locale-aware number formatting for wages, hours, amounts. **Appendix:** Translation keys for all screens in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [Internationalizing Flutter apps](https://docs.flutter.dev/accessibility-and-localization/internationalization) | Official docs |
| `flutter pub add flutter_localizations intl` | Add packages |

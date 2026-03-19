# Project 8: Form Validation

**Difficulty:** Medium

## 🎯 What to Build

Extend the name entry form with validation:

- Name must contain only: letters (a-z, A-Z, æøå, ÆØÅ), spaces, hyphens, apostrophes
- Regex pattern: `^[a-zA-ZæøåÆØÅ\s\-']+$`
- Continue button enabled only when the name is valid
- Show validation error messages when invalid

### 📋 Checklist

- [ ] Add `validator` callback to the name field
- [ ] Implement regex validation with `RegExp`
- [ ] Enable Continue button only when form is valid
- [ ] Show validation error messages on invalid input
- [ ] Use `AutovalidateMode.onUserInteraction` (or similar)

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `validator` on `TextFormField` | Validates input and returns error string |
| `AutovalidateMode` | When validation runs (e.g. `onUserInteraction`) |
| `RegExp` in Dart | Regex validation |
| `FormState.validate()` | Validate form and enable/disable submit |

## 🏗️ Why This Matters

Section 8.1: Name validation pattern. Section 8.3: Wages screen numeric validation (≥0, 0–100 for tax) in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [Form validation](https://docs.flutter.dev/cookbook/forms/validation) | Cookbook |
| [RegExp class](https://api.dart.dev/stable/dart-core/RegExp-class.html) | API reference |

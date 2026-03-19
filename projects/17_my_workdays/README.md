# Project 17: My Workdays — Full App

**Difficulty:** Advanced

## 🎯 What to Build

Combine all prior projects into the **full My Workdays app** per the specification.

| Feature | Description |
|---------|-------------|
| **Onboarding** | Language Selection → Name Entry → Home (first launch) |
| **Bottom nav** | Home \| Wages \| Salary |
| **Settings** | Accessible from main screens; theme and language |
| **Work entries** | Add, edit, delete with date/time pickers; empty state |
| **Wages screen** | Hourly wage, tax, fradrag, supplements with time windows |
| **Salary screen** | Danish payslip (gross, ATP, AM-bidrag, fradrag, tax, net) |
| **Theme & localization** | EN/DA, light/dark |
| **Persistence** | Save and load settings and work data |
| **PostHog** | Screen and event analytics |

### 📋 Checklist

- [ ] Implement onboarding flow (language → name → Home)
- [ ] Build bottom nav with Home, Wages, Salary
- [ ] Add Settings accessible from main screens
- [ ] Implement work entries CRUD with date/time pickers
- [ ] Build wages screen with supplements
- [ ] Build salary screen with Danish payslip
- [ ] Add theme switching and localization (EN/DA)
- [ ] Persist all data; integrate PostHog analytics

### Storage Recommendation

- `shared_preferences` — theme and language
- `path_provider` + JSON file or `Hive` — work entries and wages

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| Integrating all skills from projects 1–16 | Full app assembly |
| Architecture decisions | State, storage, navigation |
| End-to-end feature flows | Complete user journeys |
| Testing and polish | Reliability and UX |

## 🏗️ Why This Matters

This *is* the **My Workdays** app. See [FLUTTER_REBUILD.md](../../FLUTTER_REBUILD.md) sections 1–10 for the full spec.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [FLUTTER_REBUILD.md](../../FLUTTER_REBUILD.md) | Complete functionality spec |
| [My Workingdays Godot](https://github.com/Vandreic/MyWorkingdays-Godot) | Original app |

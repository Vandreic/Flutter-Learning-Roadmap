# Project 16: Salary Calculator Engine

**Difficulty:** Advanced

## 🎯 What to Build

A **Dart module** with salary calculation logic (no UI required):

- Functions such as `calculateGross()`, `calculateNet()`, `getATP()`
- Time-window overlap calculation (evening, night, Saturday, Sunday)
- **Unit tests** in `test/` that verify calculations against known inputs and expected outputs
- Run with `flutter test`

### 📋 Checklist

- [ ] Create pure Dart calculation functions (no UI)
- [ ] Implement gross, net, ATP, AM-bidrag, fradrag, tax
- [ ] Implement time-window overlap (evening 18–22, night 22–06, Saturday/Sunday)
- [ ] Add unit tests in `test/`
- [ ] Run `flutter test` and verify all tests pass

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| Pure Dart business logic | Separate from UI, testable |
| Time-window overlap | Evening 18–22, night 22–06, Saturday/Sunday |
| ATP tiers | ≥117h → 99 kr, ≥78h → 66 kr, ≥39h → 33 kr, <39h → 0 kr |
| AM-bidrag, fradrag, income tax | Danish payslip components |
| Unit tests | Verify calculation correctness with `flutter test` |

## 🏗️ Why This Matters

**Section 5 (FLUTTER_REBUILD.md):** Full salary calculation. **Section 5.2–5.5:** Gross components, ATP, AM-bidrag, tax, net. **Section 5.3:** Overnight shifts, midnight-crossing time windows in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [FLUTTER_REBUILD.md](../../FLUTTER_REBUILD.md) Section 5 | Calculation formulas |
| Run tests: `flutter test` | Execute unit tests |

# Project 3: Buttons and Interaction

**Difficulty:** Very Easy

## 🎯 What to Build

A screen with a button and a number displayed on screen. When the user taps the button, the number increments. Use `StatefulWidget` and `setState` to update the displayed value.

### 📋 Checklist

- [ ] Create a screen with a number and a button
- [ ] Use `StatefulWidget` for mutable state
- [ ] Call `setState` when the button is tapped
- [ ] Display the incremented value
- [ ] Understand `StatelessWidget` vs `StatefulWidget`

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `ElevatedButton` | Primary action button |
| `IconButton` | Icon-only button (e.g. for app bar) |
| `onPressed` | Callback when button is tapped |
| `setState` | Triggers rebuild when state changes (for StatefulWidget) |
| `StatefulWidget` vs `StatelessWidget` | When state changes vs when it does not |

## 🏗️ Why This Matters

**My Workdays** has many buttons: "Add entry", "Continue", "Save", "Delete", and icon buttons in the app bar (e.g. Settings). All use `onPressed` and state updates.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [Stateful and stateless widgets](https://docs.flutter.dev/ui/interactive) | Interactive widgets documentation |
| [ElevatedButton](https://api.flutter.dev/flutter/material/ElevatedButton-class.html) | API reference |
| [setState](https://api.flutter.dev/flutter/widgets/State/setState.html) | API reference |

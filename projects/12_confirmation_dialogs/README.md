# Project 12: Confirmation Dialogs

**Difficulty:** Medium

## 🎯 What to Build

Create a "Delete all" flow:

- A button labeled **Delete All**
- Tapping it shows a confirmation dialog: "Are you sure? This cannot be undone."
- Two buttons: **Cancel** and **Delete** (or Confirm)
- Only perform the delete action if the user confirms
- Optionally style the confirm button as destructive (e.g. red)

### 📋 Checklist

- [ ] Add a Delete All button
- [ ] Use `showDialog` and `AlertDialog` for the confirmation
- [ ] Implement Cancel and Delete/Confirm buttons
- [ ] Only delete when user confirms (use `Navigator.pop(context, result)`)
- [ ] Optionally style the confirm button as destructive

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `showDialog` and `AlertDialog` | Modal dialogs |
| `Navigator.pop(context, result)` | Return result (e.g. `true`/`false`) |
| Awaiting user choice | Before proceeding with action |
| Destructive style | Warning style for dangerous actions |

## 🏗️ Why This Matters

Section 2.3: Confirmation popup (Yes/No, optional warning). Section 3.4: "Delete all" confirmation before clearing entries in **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [showDialog](https://api.flutter.dev/flutter/material/showDialog.html) | API reference |
| [AlertDialog](https://api.flutter.dev/flutter/material/AlertDialog-class.html) | API reference |

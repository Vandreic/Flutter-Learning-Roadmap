# Project 4: App Shell and Bottom Navigation

**Difficulty:** Easy

## 🎯 What to Build

An app with 3 tabs: **Home**, **Wages**, and **Salary**. Each tab shows a placeholder screen (e.g. a title and icon). Tapping a tab switches the displayed content. Use `NavigationBar` and keep the selected tab in state.

> **Why NavigationBar?** Flutter docs recommend `NavigationBar` over `BottomNavigationBar` for new applications. NavigationBar is the Material 3 version with updated design tokens, improved visuals, and better alignment with the current Material Design spec. You can also use `BottomNavigationBar` if you prefer—it's still supported—but NavigationBar is the preferred choice for new apps.

### 📋 Checklist

- [x] Create an app with 3 tabs: Home, Wages, Salary
- [x] Use `NavigationBar` for the tab bar
- [x] Keep selected tab index in state
- [x] Switch between screens with `IndexedStack` or `PageView`
- [x] Each tab shows a placeholder (title and icon)

## 📚 What to Learn

| Concept | Description |
|---------|-------------|
| `NavigationBar` | Material 3 tab bar at bottom of screen (use `NavigationDestination` for items) |
| `IndexedStack` or `PageView` | Switching between screens without rebuilding |
| Managing selected tab index | State for current tab |
| `NavigationDestination` | Icon and label for each tab in NavigationBar |

## 🏗️ Why This Matters

Section 2.2 of the spec: Bottom nav bar (Home | Wages | Salary). This is the main navigation structure of **My Workdays**.

---

## 🔗 Resources

| Resource | Description |
|----------|-------------|
| [NavigationBar](https://api.flutter.dev/flutter/material/NavigationBar-class.html) | API reference (recommended) |
| [BottomNavigationBar](https://api.flutter.dev/flutter/material/BottomNavigationBar-class.html) | API reference (alternative) |
| [IndexedStack](https://api.flutter.dev/flutter/widgets/IndexedStack-class.html) | API reference |
| [PageView](https://api.flutter.dev/flutter/widgets/PageView-class.html) | API reference |

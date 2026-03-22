import 'package:flutter/material.dart';

class SettingsScreenWidget extends StatelessWidget {
  const SettingsScreenWidget({
    super.key,
    required this.themeMode,
    required this.onThemeChanged,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode>
  onThemeChanged; // Same as final Function(ThemeMode) onThemeChanged;

  static const List<DropdownMenuEntry<ThemeMode>> _dropdownMenuEntries = [
    DropdownMenuEntry(value: ThemeMode.light, label: "Light"),
    DropdownMenuEntry(value: ThemeMode.dark, label: "Dark"),
    DropdownMenuEntry(value: ThemeMode.system, label: "System"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              "Settings Screen",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Icon(Icons.settings, size: 40),
            SizedBox(height: 20),
            Text(
              "Choose Theme",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            DropdownMenu<ThemeMode>(
              initialSelection: themeMode,
              dropdownMenuEntries: _dropdownMenuEntries,
              onSelected: (value) {
                if (value != null) onThemeChanged(value);
              },
            ),
          ],
        ),
      ),
    );
  }
}

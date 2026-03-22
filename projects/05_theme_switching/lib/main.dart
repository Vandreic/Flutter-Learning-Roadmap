import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/wages_screen.dart';
import 'screens/salary_screen.dart';
import 'screens/settings_screen.dart';

const Color seedColor = Colors.deepPurple;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _selectedIndex = 0;
  ThemeMode _themeMode = ThemeMode.system;

  void _onThemeChanged(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  static final List<NavigationDestination> _destinations =
      <NavigationDestination>[
        NavigationDestination(icon: Icon(Icons.home), label: "Home"),
        NavigationDestination(icon: Icon(Icons.schedule), label: "Wages"),
        NavigationDestination(icon: Icon(Icons.paid), label: "Salary"),
        NavigationDestination(icon: Icon(Icons.settings), label: "Settings"),
      ];

  List<Widget> get _screens => [
    const HomeScreenWidget(),
    const WagesScreenWidget(),
    const SalaryScreenWidget(),
    SettingsScreenWidget(
      themeMode: _themeMode,
      onThemeChanged: _onThemeChanged,
    ),
  ];

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Switching',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.light,
        ),
        appBarTheme: AppBarTheme(backgroundColor: Colors.deepPurple.shade400),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: seedColor,
          brightness: Brightness.dark,
        ),
        appBarTheme: AppBarTheme(backgroundColor: Colors.deepPurple.shade600),
      ),
      themeMode: _themeMode,
      home: Scaffold(
        appBar: AppBar(title: Text("Theme Switching"), centerTitle: true),
        body: (IndexedStack(index: _selectedIndex, children: _screens)),
        bottomNavigationBar: NavigationBar(
          destinations: _destinations,
          selectedIndex: _selectedIndex,
          onDestinationSelected: (int index) {
            _onDestinationSelected(index);
          },
          indicatorColor: Theme.of(context).colorScheme.inversePrimary,
        ),
      ),
    );
  }
}

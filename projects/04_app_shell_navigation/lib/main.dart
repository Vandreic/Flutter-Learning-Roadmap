import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/wages_screen.dart';
import 'screens/salary_screen.dart';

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

  static final List<NavigationDestination> _destinations =
      <NavigationDestination>[
        NavigationDestination(icon: Icon(Icons.home), label: "Home"),
        NavigationDestination(icon: Icon(Icons.schedule), label: "Wages"),
        NavigationDestination(icon: Icon(Icons.paid), label: "Salary"),
      ];

  static final List<Widget> _screens = <Widget>[
    const HomeScreenWidget(),
    const WagesScreenWidget(),
    const SalaryScreenWidget(),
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
      title: 'App Shell Navigation',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: Scaffold(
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

import 'package:flutter/material.dart';

class SalaryScreenWidget extends StatelessWidget {
  const SalaryScreenWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Text(
              "Salary Screen",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Icon(Icons.paid, size: 40),
          ],
        ),
      ),
    );
  }
}

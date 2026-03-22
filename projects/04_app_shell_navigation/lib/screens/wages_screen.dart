import 'package:flutter/material.dart';
import 'wages/evening_wage_page.dart';
import 'wages/night_wage_page.dart';
import 'wages/weekend_wage_page.dart';

class WagesScreenWidget extends StatefulWidget {
  const WagesScreenWidget({super.key});

  @override
  State<WagesScreenWidget> createState() => _WagesScreenWidgetState();
}

class _WagesScreenWidgetState extends State<WagesScreenWidget> {
  final _pageController = PageController(initialPage: 0);

  Axis _scrollDirection = Axis.horizontal;
  IconData _icon = Icons.swap_horiz;

  void _onPressed() {
    setState(() {
      _scrollDirection = _scrollDirection == Axis.horizontal
          ? Axis.vertical
          : Axis.horizontal;
      _icon = _icon == Icons.swap_horiz ? Icons.swap_vert : Icons.swap_horiz;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        scrollDirection: _scrollDirection,
        children: [
          const EveningWagePage(),
          const NightWagePage(),
          const WeekendWagePage(),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _onPressed();
        },
        child: Icon(_icon),
      ),
    );
  }
}

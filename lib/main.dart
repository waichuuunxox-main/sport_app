import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'pages/schedule_page.dart';
import 'pages/result_page.dart';
import 'pages/standings_page.dart';
import 'pages/scorers_page.dart';

void main() {
  runApp(const ProviderScope(child: FootballDashboardApp()));
}

class FootballDashboardApp extends StatelessWidget {
  const FootballDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football Dashboard',
      theme: ThemeData(useMaterial3: true),
      home: const DashboardHome(),
    );
  }
}

class DashboardHome extends StatefulWidget {
  const DashboardHome({super.key});

  @override
  State<DashboardHome> createState() => _DashboardHomeState();
}

class _DashboardHomeState extends State<DashboardHome> {
  int _index = 0;
  final _pages = const [
    SchedulePage(),
    ResultPage(),
    StandingsPage(),
    ScorersPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.calendar_today), label: '賽程'),
          NavigationDestination(icon: Icon(Icons.sports_soccer), label: '賽果'),
          NavigationDestination(icon: Icon(Icons.leaderboard), label: '積分榜'),
          NavigationDestination(icon: Icon(Icons.star), label: '射手榜'),
        ],
      ),
    );
  }
}
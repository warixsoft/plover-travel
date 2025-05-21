import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:plover/theme.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        backgroundColor: sea,
        indicatorColor: coral.withOpacity(0.35),
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: navigationShell.goBranch,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.map_outlined), label: 'Trips'),
          NavigationDestination(icon: Icon(Icons.airline_seat_recline_normal_outlined), label: 'Hold'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'You'),
        ],
      ),
    );
  }
}

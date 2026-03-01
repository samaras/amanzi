import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/splash/splash_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/dams/dam_list_screen.dart';
import '../features/rivers/river_list_screen.dart';
import '../features/usage_calculator/usage_calculator_screen.dart';
import '../features/alerts/alerts_screen.dart';
import '../features/explore/explore_screen.dart';
import '../features/rainfall/rainfall_screen.dart';
import '../features/maps/water_map_screen.dart';
import '../features/restrictions/restrictions_screen.dart';
import '../features/self_sufficiency/self_sufficiency_screen.dart';
import '../app/app_drawer.dart';
import '../shared/widgets/shared_appbar.dart';
import '../features/alerts/alert_repository.dart';
import '../features/alerts/alert_model.dart';

class HomeShell extends StatefulWidget {
  final Widget child;
  const HomeShell({required this.child, super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _calculateIndex(String location) {
    if (location.startsWith('/dashboard')) return 0;
    if (location.startsWith('/water')) return 1;
    if (location.startsWith('/usage')) return 2;
    if (location.startsWith('/alerts')) return 3;
    if (location.startsWith('/explore')) return 4;
    return 0;
  }

  final _routes = ['/dashboard', '/water', '/usage', '/alerts', '/explore'];

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).location;
    final idx = _calculateIndex(location);
    final unreadCrit = AlertRepository.loadAlerts().any(
      (a) => a.severity == AlertSeverity.critical && !a.isRead,
    );
    return Scaffold(
      appBar: SharedAppBar(title: _screenTitle(location)),
      drawer: const AppDrawer(),
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: idx,
        onTap: (i) => context.go(_routes[i]),
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          const BottomNavigationBarItem(
            icon: Icon(Icons.water),
            label: 'Water',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.show_chart),
            label: 'My Usage',
          ),
          BottomNavigationBarItem(
            icon: Stack(
              children: [
                const Icon(Icons.add_alert),
                if (unreadCrit)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            label: 'Alerts',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
        ],
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.cyanAccent,
        unselectedItemColor: Colors.white70,
        backgroundColor: Colors.blueGrey[900],
      ),
    );
  }

  String _screenTitle(String location) {
    if (location.startsWith('/dashboard')) return 'Home';
    if (location.startsWith('/water/dams')) return 'Dams & Rivers';
    if (location.startsWith('/water/rivers')) return 'Dams & Rivers';
    if (location.startsWith('/water')) return 'Water';
    if (location.startsWith('/usage')) return 'My Usage';
    if (location.startsWith('/alerts')) return 'Alerts';
    if (location.startsWith('/explore')) return 'Explore';
    if (location.startsWith('/rainfall')) return 'Rainfall';
    if (location.startsWith('/map')) return 'Map';
    if (location.startsWith('/restrictions')) return 'Restrictions';
    if (location.startsWith('/self_sufficiency')) return 'Self-Sufficiency';
    return 'AquaSA';
  }
}

final GoRouter router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
    ShellRoute(
      builder: (context, state, child) => HomeShell(child: child),
      routes: [
        GoRoute(
          path: '/dashboard',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: DashboardScreen()),
        ),
        GoRoute(path: '/water', redirect: (c, s) => '/water/dams'),
        GoRoute(
          path: '/water/dams',
          pageBuilder: (c, s) => const NoTransitionPage(child: DamListScreen()),
        ),
        GoRoute(
          path: '/water/rivers',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: RiverListScreen()),
        ),
        GoRoute(
          path: '/usage',
          pageBuilder: (c, s) =>
              const NoTransitionPage(child: UsageCalculatorScreen()),
        ),
        GoRoute(
          path: '/alerts',
          pageBuilder: (c, s) => const NoTransitionPage(child: AlertsScreen()),
        ),
        GoRoute(
          path: '/explore',
          pageBuilder: (c, s) => const NoTransitionPage(child: ExploreScreen()),
        ),
      ],
    ),
    GoRoute(
      path: '/rainfall',
      pageBuilder: (c, s) => const NoTransitionPage(child: RainfallScreen()),
    ),
    GoRoute(
      path: '/map',
      pageBuilder: (c, s) => const NoTransitionPage(child: WaterMapScreen()),
    ),
    GoRoute(
      path: '/restrictions',
      pageBuilder: (c, s) =>
          const NoTransitionPage(child: RestrictionsScreen()),
    ),
    GoRoute(
      path: '/self_sufficiency',
      pageBuilder: (c, s) =>
          const NoTransitionPage(child: SelfSufficiencyScreen()),
    ),
  ],
);

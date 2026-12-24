import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:naviscope/l10n/app_localizations.dart';

import '../features/about/about_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/device/device_screen.dart';
import '../features/learn/learn_screen.dart';
import '../features/map/map_screen.dart';
import '../features/more/more_screen.dart';
import '../features/permission/location_gate.dart';
import '../features/satellites/satellites_screen.dart';
import '../features/sessions/sessions_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/skyplot/skyplot_screen.dart';
import '../features/tools/compass/compass_screen.dart';
import '../features/tools/coordinates/coordinates_screen.dart';
import '../features/tools/speedometer/speedometer_screen.dart';
import '../features/tools/tools_screen.dart';

/// The five tabs live in a shell. Every other page is pushed on top of it, so
/// any tab can open it with `context.push` and "back" returns to that tab.
final appRouterProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/dashboard',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            _AppShell(navigationShell: navigationShell),
        branches: [
          _tab('/dashboard', (l10n) => l10n.brandNaviscope,
              const DashboardScreen()),
          _tab('/satellites', (l10n) => l10n.satellitesTitle,
              const SatellitesScreen()),
          _tab('/sky', (l10n) => l10n.skyViewTitle, const SkyplotScreen()),
          _tab('/map', (l10n) => l10n.mapTitle, const MapScreen()),
          StatefulShellBranch(routes: [
            GoRoute(
              path: '/more',
              builder: (context, state) => const MoreScreen(),
            ),
          ]),
        ],
      ),
      _page('/sessions', const SessionsScreen()),
      _page('/tools', const ToolsScreen()),
      _page('/tools/compass', const CompassScreen()),
      _page('/tools/speedometer', const SpeedometerScreen()),
      _page('/tools/coordinates', const CoordinatesScreen()),
      _page('/learn', const LearnScreen()),
      _page('/device', const DeviceScreen()),
      _page('/settings', const SettingsScreen()),
      _page('/about', const AboutScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});

/// A tab that shows live data and therefore needs location access.
StatefulShellBranch _tab(
  String path,
  String Function(AppLocalizations) title,
  Widget screen,
) {
  return StatefulShellBranch(routes: [
    GoRoute(
      path: path,
      builder: (context, state) => LocationGate(
        title: title(AppLocalizations.of(context)!),
        child: screen,
      ),
    ),
  ]);
}

GoRoute _page(String path, Widget screen) =>
    GoRoute(path: path, builder: (context, state) => screen);

class _AppShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _AppShell({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final index = navigationShell.currentIndex;

    // Back returns to the first tab before it leaves the app.
    return PopScope(
      canPop: index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) navigationShell.goBranch(0);
      },
      child: Scaffold(
        body: navigationShell,
        // Five labels share the width of the phone, so beyond this size they
        // would wrap or be cut off. Screen readers still read them in full.
        bottomNavigationBar: MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.1,
          child: NavigationBar(
            selectedIndex: index,
            onDestinationSelected: (selected) => navigationShell.goBranch(
              selected,
              initialLocation: selected == index,
            ),
            destinations: [
              NavigationDestination(
                icon: const Icon(Icons.dashboard_outlined),
                selectedIcon: const Icon(Icons.dashboard),
                label: l10n.navDashboard,
              ),
              NavigationDestination(
                icon: const Icon(Icons.satellite_alt_outlined),
                selectedIcon: const Icon(Icons.satellite_alt),
                label: l10n.navSatellites,
              ),
              NavigationDestination(
                icon: const Icon(Icons.radar_outlined),
                selectedIcon: const Icon(Icons.radar),
                label: l10n.navSky,
              ),
              NavigationDestination(
                icon: const Icon(Icons.map_outlined),
                selectedIcon: const Icon(Icons.map),
                label: l10n.navMap,
              ),
              NavigationDestination(
                icon: const Icon(Icons.menu),
                label: l10n.navMore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

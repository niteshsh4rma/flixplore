import 'package:flixplore/core/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class DashboardScreen extends StatefulWidget {
  final String route;
  final Widget child;

  const DashboardScreen({
    super.key,
    required this.route,
    required this.child,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _getSelectedIndex(widget.route),
        onDestinationSelected: (value) {
          switch (value) {
            case 0:
              GoRouter.of(context).pushReplacementNamed(HomeRoute.name);
              break;
            case 1:
              GoRouter.of(context).pushReplacementNamed(SearchRoute.name);
              break;
            case 2:
              GoRouter.of(context).pushReplacementNamed(FavoritesRoute.name);
              break;
            case 3:
              GoRouter.of(context).pushReplacementNamed(SettingsRoute.name);
              break;
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
          NavigationDestination(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
      body: widget.child,
    );
  }

  int _getSelectedIndex(String route) {
    if (route == HomeRoute.path) {
      return HomeRoute.index;
    } else if (route == SearchRoute.path) {
      return SearchRoute.index;
    } else if (route == FavoritesRoute.path) {
      return FavoritesRoute.index;
    } else if (route == SettingsRoute.path) {
      return SettingsRoute.index;
    } else {
      return HomeRoute.index;
    }
  }
}

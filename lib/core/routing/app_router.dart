import 'package:flixplore/presentation/dashboard/dashboard_screen.dart';
import 'package:flixplore/presentation/detail/detail_screen.dart';
import 'package:flixplore/presentation/favorites/favorites_screen.dart';
import 'package:flixplore/presentation/home/home_screen.dart';
import 'package:flixplore/core/routing/app_routes.dart';
import 'package:flixplore/presentation/search/search_screen.dart';
import 'package:flixplore/presentation/settings/settings_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: HomeRoute.path,
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          return DashboardScreen(
            route: state.topRoute!.path,
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: HomeRoute.path,
            name: HomeRoute.name,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: SearchRoute.path,
            name: SearchRoute.name,
            builder: (context, state) => const SearchScreen(),
          ),
          GoRoute(
            path: FavoritesRoute.path,
            name: FavoritesRoute.name,
            builder: (context, state) => const FavoritesScreen(),
          ),
          GoRoute(
            path: SettingsRoute.path,
            name: SettingsRoute.name,
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: DetailsRoute.path,
        name: DetailsRoute.name,
        builder: (context, state) => const DetailScreen(),
      ),
    ],
  );
}

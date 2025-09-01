import 'package:flixplore/presentation/dashboard/dashboard_screen.dart';
import 'package:flixplore/presentation/detail/screens/detail_screen.dart';
import 'package:flixplore/presentation/favorites/screens/favorites_screen.dart';
import 'package:flixplore/presentation/home/screens/home_screen.dart';
import 'package:flixplore/core/routing/app_routes.dart';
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
            path: FavoritesRoute.path,
            name: FavoritesRoute.name,
            builder: (context, state) => const FavoritesScreen(),
          ),
        ],
      ),
      GoRoute(
        path: DetailsRoute.path,
        name: DetailsRoute.name,
        builder: (context, state) => DetailScreen(
          movieId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
        ),
      ),
    ],
  );
}

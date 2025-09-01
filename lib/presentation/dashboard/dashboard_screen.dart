import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/core/routing/app_routes.dart';
import 'package:flixplore/domain/use_cases/get_movies_from_search_use_case.dart';
import 'package:flixplore/presentation/search/bloc/search_bloc.dart';
import 'package:flixplore/presentation/search/widgets/movie_search_delegate.dart';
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
              final SearchBloc searchBloc = SearchBloc(
                getMoviesFromSearchUseCase: Di.injector<GetMoviesFromSearchUseCase>(),
              );
              showSearch(
                context: context,
                delegate: MovieSearchDelegate(searchBloc: searchBloc),
              ).then(
                (movie) {
                  searchBloc.close();
                  if (context.mounted && movie != null) {
                    GoRouter.of(context).pushNamed(
                      DetailsRoute.name,
                      pathParameters: {'id': movie.id.toString()},
                    );
                  }
                },
              );
              break;
            case 2:
              GoRouter.of(context).pushReplacementNamed(FavoritesRoute.name);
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
        ],
      ),
      body: widget.child,
    );
  }

  int _getSelectedIndex(String route) {
    if (route == HomeRoute.path) {
      return HomeRoute.index;
    } else if (route == FavoritesRoute.path) {
      return FavoritesRoute.index;
    } else {
      return HomeRoute.index;
    }
  }
}

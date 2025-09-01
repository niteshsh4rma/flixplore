import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/core/extensions/localization_extension.dart';
import 'package:flixplore/core/routing/app_router.dart';
import 'package:flixplore/domain/use_cases/add_to_favorites_use_case.dart';
import 'package:flixplore/domain/use_cases/get_currently_playing_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/get_favorite_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/get_popular_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/remove_from_favorites_use_case.dart';
import 'package:flixplore/l10n/app_localizations.dart';
import 'package:flixplore/presentation/favorites/bloc/favorite_bloc.dart';
import 'package:flixplore/presentation/home/bloc/home_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (_) => HomeBloc(
            getCurrentlyPlayingMoviesUseCase: Di.injector<GetCurrentlyPlayingMoviesUseCase>(),
            getPopularMoviesUseCase: Di.injector<GetPopularMoviesUseCase>(),
          )..add(const GetInitialData()),
        ),
        BlocProvider<FavoriteBloc>(
          create: (_) => FavoriteBloc(
            getFavoriteMoviesUseCase: Di.injector<GetFavoriteMoviesUseCase>(),
            addToFavoritesUseCase: Di.injector<AddToFavoritesUseCase>(),
            removeFromFavoritesUseCase: Di.injector<RemoveFromFavoritesUseCase>(),
          )..add(LoadFavoriteMovies()),
        ),
      ],
      child: MaterialApp.router(
        theme: ThemeData.dark(),
        onGenerateTitle: (context) => context.loc.appName,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        routerConfig: AppRouter.router,
      ),
    );
  }
}

import 'package:flixplore/core/di/di_options.dart';
import 'package:flixplore/core/network/api_client.dart';
import 'package:flixplore/core/network/tmdb_dio.dart';
import 'package:flixplore/data/data_sources/local_data_source.dart';
import 'package:flixplore/data/data_sources/remote_data_source.dart';
import 'package:flixplore/data/repositories/movies_repository.i.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';
import 'package:flixplore/domain/use_cases/add_to_favorites_use_case.dart';
import 'package:flixplore/domain/use_cases/get_currently_playing_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/get_favorite_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/get_movie_detail_use_case.dart';
import 'package:flixplore/domain/use_cases/get_movies_from_search_use_case.dart';
import 'package:flixplore/domain/use_cases/get_popular_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/remove_from_favorites_use_case.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

class Di {
  static final GetIt injector = GetIt.instance;

  static void init(DiOptions diOptions) {
    injector.registerLazySingleton<TmdbDio>(
      () => TmdbDio(apiReadAccessToken: diOptions.apiReadAccessToken),
    );
    injector.registerLazySingleton<Logger>(
      () => Logger(),
    );
    injector.registerLazySingleton<ApiClient>(
      () => ApiClient(injector<TmdbDio>().dio),
    );
    injector.registerLazySingleton<RemoteDataSource>(
      () => RemoteDataSource(injector<ApiClient>()),
    );
    injector.registerLazySingleton<LocalDataSource>(
      () => LocalDataSource(),
    );
    injector.registerLazySingleton<MoviesRepository>(
      () => MoviesRepositoryImpl(
        injector<RemoteDataSource>(),
        injector<LocalDataSource>(),
      ),
    );
    injector.registerLazySingleton<GetPopularMoviesUseCase>(
      () => GetPopularMoviesUseCase(injector<MoviesRepository>()),
    );
    injector.registerLazySingleton<GetCurrentlyPlayingMoviesUseCase>(
      () => GetCurrentlyPlayingMoviesUseCase(injector<MoviesRepository>()),
    );
    injector.registerLazySingleton<GetMoviesFromSearchUseCase>(
      () => GetMoviesFromSearchUseCase(injector<MoviesRepository>()),
    );
    injector.registerLazySingleton<GetMovieDetailUseCase>(
      () => GetMovieDetailUseCase(injector<MoviesRepository>()),
    );
    injector.registerLazySingleton<GetFavoriteMoviesUseCase>(
      () => GetFavoriteMoviesUseCase(injector<MoviesRepository>()),
    );
    injector.registerLazySingleton<AddToFavoritesUseCase>(
      () => AddToFavoritesUseCase(injector<MoviesRepository>()),
    );
    injector.registerLazySingleton<RemoveFromFavoritesUseCase>(
      () => RemoveFromFavoritesUseCase(injector<MoviesRepository>()),
    );
  }
}

import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/data/data_sources/local_data_source.dart';
import 'package:flixplore/data/data_sources/remote_data_source.dart';
import 'package:flixplore/data/models/movie_model.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';
import 'package:logger/logger.dart';

class MoviesRepositoryImpl implements MoviesRepository {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  MoviesRepositoryImpl(
    this.remoteDataSource,
    this.localDataSource,
  );

  @override
  Future<List<MovieModel>> getPopularMovies({
    required int page,
  }) async {
    try {
      final response = await localDataSource.getPopularMovies(page: page);
      if (response == null) {
        final List<MovieModel>? response = await remoteDataSource.getPopularMovies(page: page);
        if (response != null) {
          await localDataSource.savePopularMovies(response);
          return response;
        } else {
          throw Exception("Failed to fetch popular movies");
        }
      }

      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching popular movies from server: $e",
        stackTrace: st,
      );
      final response = await localDataSource.getPopularMovies(page: page);
      if (response == null) {
        throw Exception("Failed to fetch popular movies");
      }
      return response;
    }
  }

  @override
  Future<List<MovieModel>> getCurrentlyPlayingMovies({
    required int page,
  }) async {
    try {
      final response = await localDataSource.getCurrentlyPlayingMovies(page: page);
      if (response == null) {
        final List<MovieModel>? response = await remoteDataSource.getCurrentlyPlayingMovies(page: page);
        if (response != null) {
          await localDataSource.saveCurrentlyPlayingMovies(response);
          return response;
        } else {
          throw Exception("Failed to fetch currently playing movies");
        }
      }

      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching currently playing movies from server: $e",
        stackTrace: st,
      );
      final response = await localDataSource.getCurrentlyPlayingMovies(page: page);
      if (response == null) {
        throw Exception("Failed to fetch currently playing movies");
      }
      return response;
    }
  }

  @override
  Future<List<MovieModel>> getMoviesFromSearch({
    required String query,
  }) async {
    try {
      final List<MovieModel> response = await remoteDataSource.getMoviesFromSearch(query: query);
      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching movies from search from server: $e",
        stackTrace: st,
      );
      return [];
    }
  }

  @override
  Future<MovieModel?> getMovieDetail({
    required int id,
  }) async {
    try {
      final MovieModel? response = await remoteDataSource.getMovieDetail(id: id);
      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching movie details from server: $e",
        stackTrace: st,
      );
      return null;
    }
  }

  @override
  Future<List<MovieModel>?> getFavoriteMovies() async {
    try {
      final response = await localDataSource.getFavoriteMovies();
      if (response == null) {
        return [];
      }
      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching favorite movies from local database: $e",
        stackTrace: st,
      );
      return null;
    }
  }

  @override
  Future<List<MovieModel>?> addToFavorites(MovieModel movie) async {
    try {
      final response = await localDataSource.addToFavorites(movie);
      if (response == null) {
        throw Exception("Failed to add movie to favorites");
      }
      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error adding movie to favorites in local database: $e",
        stackTrace: st,
      );
      return null;
    }
  }

  @override
  Future<List<MovieModel>?> removeFromFavorites(MovieModel movie) async {
    try {
      final response = await localDataSource.removeFromFavorites(movie);
      if (response == null) {
        throw Exception("Failed to remove movie from favorites");
      }
      return response;
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error removing movie from favorites in local database: $e",
        stackTrace: st,
      );
      return null;
    }
  }
}

import 'package:flixplore/data/models/movie_model.dart';

abstract class MoviesRepository {
  Future<List<MovieModel>> getPopularMovies({
    required int page,
  });

  Future<List<MovieModel>> getCurrentlyPlayingMovies({
    required int page,
  });

  Future<List<MovieModel>> getMoviesFromSearch({
    required String query,
  });

  Future<MovieModel?> getMovieDetail({
    required int id,
  });

  Future<List<MovieModel>?> getFavoriteMovies();

  Future<List<MovieModel>?> addToFavorites(MovieModel movie);

  Future<List<MovieModel>?> removeFromFavorites(MovieModel movie);
}

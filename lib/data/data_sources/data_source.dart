import 'package:flixplore/data/models/movie_model.dart';

abstract class DataSource {
  Future<List<MovieModel>?> getPopularMovies({
    required int page,
  });

  Future<List<MovieModel>?> getCurrentlyPlayingMovies({
    required int page,
  });
}

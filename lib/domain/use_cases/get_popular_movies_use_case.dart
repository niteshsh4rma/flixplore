import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';
import 'package:logger/logger.dart';

class GetPopularMoviesUseCase {
  final MoviesRepository moviesRepository;

  GetPopularMoviesUseCase(this.moviesRepository);

  Future<List<MovieEntity>> call({int page = 1}) async {
    try {
      final movies = await moviesRepository.getPopularMovies(
        page: page,
      );
      return movies.map(MovieEntity.fromModel).toList();
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching popular movies: $e",
        stackTrace: st,
      );
      return [];
    }
  }
}

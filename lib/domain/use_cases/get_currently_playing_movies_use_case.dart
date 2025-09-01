import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';
import 'package:logger/logger.dart';

class GetCurrentlyPlayingMoviesUseCase {
  final MoviesRepository moviesRepository;

  GetCurrentlyPlayingMoviesUseCase(this.moviesRepository);

  Future<List<MovieEntity>> call({int page = 1}) async {
    try {
      final movieModels = await moviesRepository.getCurrentlyPlayingMovies(
        page: page,
      );
      return movieModels.map(MovieEntity.fromModel).toList();
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching currently playing movies: $e",
        stackTrace: st,
      );
      return [];
    }
  }
}

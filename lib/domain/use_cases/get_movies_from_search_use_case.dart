import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';
import 'package:logger/logger.dart';

class GetMoviesFromSearchUseCase {
  final MoviesRepository moviesRepository;

  GetMoviesFromSearchUseCase(this.moviesRepository);

  Future<List<MovieEntity>> call({
    required String query,
  }) async {
    try {
      final movieModels = await moviesRepository.getMoviesFromSearch(
        query: query,
      );
      return movieModels.map(MovieEntity.fromModel).toList();
    } catch (e, st) {
      Di.injector<Logger>().e(
        "Error fetching movies from search: $e",
        stackTrace: st,
      );
      return [];
    }
  }
}

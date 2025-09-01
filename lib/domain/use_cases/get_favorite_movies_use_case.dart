import 'package:flixplore/core/di/di.dart';
import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';
import 'package:logger/logger.dart';

class GetFavoriteMoviesUseCase {
  final MoviesRepository repository;

  GetFavoriteMoviesUseCase(this.repository);

  Future<List<MovieEntity>> call() async {
    try {
      final movieModels = await repository.getFavoriteMovies();
      if (movieModels == null) {
        return [];
      }
      return movieModels.map((model) => MovieEntity.fromModel(model)).toList();
    } catch (e) {
      Di.injector<Logger>().e("Error fetching favorite movies: $e");
      return [];
    }
  }
}

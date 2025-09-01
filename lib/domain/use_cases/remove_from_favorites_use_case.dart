import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';

class RemoveFromFavoritesUseCase {
  final MoviesRepository repository;

  RemoveFromFavoritesUseCase(this.repository);

  Future<List<MovieEntity>> call(MovieEntity movie) async {
    final updatedMovies = await repository.removeFromFavorites(movie.toModel());
    return updatedMovies?.map(MovieEntity.fromModel).toList() ?? [];
  }
}

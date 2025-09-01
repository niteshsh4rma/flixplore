import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';

class AddToFavoritesUseCase {
  final MoviesRepository repository;

  AddToFavoritesUseCase(this.repository);

  Future<List<MovieEntity>> call(MovieEntity movie) async {
    final updatedMovies = await repository.addToFavorites(movie.toModel());
    return updatedMovies?.map(MovieEntity.fromModel).toList() ?? [];
  }
}

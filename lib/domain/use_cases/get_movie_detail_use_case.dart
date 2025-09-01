import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/repositories/movies_repository.dart';

class GetMovieDetailUseCase {
  final MoviesRepository moviesRepository;

  GetMovieDetailUseCase(this.moviesRepository);

  Future<MovieEntity?> call(int id) async {
    final model = await moviesRepository.getMovieDetail(id: id);
    if (model != null) {
      return MovieEntity.fromModel(model);
    }
    return null;
  }
}

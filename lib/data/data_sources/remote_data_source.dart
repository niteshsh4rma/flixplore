import 'package:flixplore/core/network/api_client.dart';
import 'package:flixplore/data/data_sources/data_source.dart';
import 'package:flixplore/data/models/movie_model.dart';

class RemoteDataSource implements DataSource {
  final ApiClient apiClient;

  RemoteDataSource(this.apiClient);

  @override
  Future<List<MovieModel>?> getPopularMovies({
    required int page,
  }) async {
    final movieModels = await apiClient.getPopularMovies(page: page);
    return movieModels.results;
  }

  @override
  Future<List<MovieModel>?> getCurrentlyPlayingMovies({
    required int page,
  }) async {
    final movieModels = await apiClient.getCurrentlyPlayingMovies(page: page);
    return movieModels.results;
  }

  Future<List<MovieModel>> getMoviesFromSearch({
    required String query,
  }) async {
    final movieModels = await apiClient.getMoviesFromSearch(query: query);
    return movieModels.results;
  }

  Future<MovieModel?> getMovieDetail({
    required int id,
  }) async {
    return apiClient.getMovieDetail(id: id);
  }
}

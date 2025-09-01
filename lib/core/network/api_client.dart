import 'package:dio/dio.dart';
import 'package:flixplore/data/models/movie_model.dart';
import 'package:flixplore/data/models/movies_response_model.dart';
import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: 'https://api.themoviedb.org/3/')
abstract class ApiClient {
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;

  @GET('/movie/popular')
  Future<MoviesResponseModel> getPopularMovies({
    @Query('language') String language = 'en-US',
    @Query('page') int page = 1,
  });

  @GET('/movie/now_playing')
  Future<MoviesResponseModel> getCurrentlyPlayingMovies({
    @Query('language') String language = 'en-US',
    @Query('page') int page = 1,
  });

  @GET('/search/movie')
  Future<MoviesResponseModel> getMoviesFromSearch({
    @Query('query') required String query,
  });

  @GET('/movie/{id}')
  Future<MovieModel> getMovieDetail({
    @Path('id') required int id,
  });
}

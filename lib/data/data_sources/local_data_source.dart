import 'dart:convert';

import 'package:flixplore/data/data_sources/data_source.dart';
import 'package:flixplore/data/models/movie_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalDataSource implements DataSource {
  static const String currentPlayingMoviesKey = 'current_playing_movies';
  static const String popularMoviesKey = 'popular_movies';
  static const String favoriteMoviesKey = 'favorite_movies';

  @override
  Future<List<MovieModel>?> getCurrentlyPlayingMovies({
    required int page,
  }) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final movieStrings = sharedPreferences.getString(currentPlayingMoviesKey);
    if (movieStrings != null) {
      final cachedData = <MovieModel>[];
      cachedData.addAll(
        (jsonDecode(movieStrings) as List).map((json) {
          return MovieModel.fromJson(json);
        }),
      );
      return cachedData;
    }
    return null;
  }

  @override
  Future<List<MovieModel>?> getPopularMovies({
    required int page,
  }) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final movieStrings = sharedPreferences.getString(popularMoviesKey);
    if (movieStrings != null) {
      final cachedData = <MovieModel>[];
      cachedData.addAll(
        (jsonDecode(movieStrings) as List).map((json) {
          return MovieModel.fromJson(json);
        }),
      );
      return cachedData;
    }
    return null;
  }

  Future<void> saveCurrentlyPlayingMovies(List<MovieModel> movies) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final moviesString = jsonEncode(movies);
    await sharedPreferences.setString(currentPlayingMoviesKey, moviesString);
    return;
  }

  Future<void> savePopularMovies(List<MovieModel> movies) async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final movieString = jsonEncode(movies);
    await sharedPreferences.setString(popularMoviesKey, movieString);
    return;
  }

  Future<List<MovieModel>?> getFavoriteMovies() async {
    final sharedPreferences = await SharedPreferences.getInstance();
    final moviesStrings = sharedPreferences.getString(favoriteMoviesKey);
    if (moviesStrings != null) {
      return (jsonDecode(moviesStrings) as List).map<MovieModel>((json) => MovieModel.fromJson(json)).toList();
    }
    return null;
  }

  Future<List<MovieModel>?> addToFavorites(MovieModel movie) async {
    final movies = await getFavoriteMovies();
    List<MovieModel> moviesList = [];
    if (movies != null) {
      moviesList = movies;
    }
    moviesList.add(movie);
    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(favoriteMoviesKey, jsonEncode(moviesList));
    return moviesList;
  }

  Future<List<MovieModel>?> removeFromFavorites(MovieModel movie) async {
    final movies = await getFavoriteMovies();
    if (movies == null) return null;

    movies.remove(movie);
    final SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    await sharedPreferences.setString(favoriteMoviesKey, jsonEncode(movies));
    return movies;
  }
}

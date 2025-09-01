import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/use_cases/add_to_favorites_use_case.dart';
import 'package:flixplore/domain/use_cases/get_favorite_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/remove_from_favorites_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'favorite_event.dart';
part 'favorite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  final GetFavoriteMoviesUseCase getFavoriteMoviesUseCase;
  final AddToFavoritesUseCase addToFavoritesUseCase;
  final RemoveFromFavoritesUseCase removeFromFavoritesUseCase;

  FavoriteBloc({
    required this.getFavoriteMoviesUseCase,
    required this.addToFavoritesUseCase,
    required this.removeFromFavoritesUseCase,
  }) : super(FavoriteInitial()) {
    on<LoadFavoriteMovies>(_onLoadFavoriteMovies);
    on<AddToFavorites>(_addToFavorites);
    on<RemoveFromFavorites>(_removeFromFavorites);
  }

  void _onLoadFavoriteMovies(
    LoadFavoriteMovies event,
    Emitter<FavoriteState> emit,
  ) async {
    emit(FavoriteMoviesLoading());
    final movies = await getFavoriteMoviesUseCase();
    emit(FavoriteMoviesLoaded(movies));
  }

  void _addToFavorites(
    AddToFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    final movies = await addToFavoritesUseCase(event.movie);
    emit(AddedToFavorites(movies));
  }

  void _removeFromFavorites(
    RemoveFromFavorites event,
    Emitter<FavoriteState> emit,
  ) async {
    final movies = await removeFromFavoritesUseCase(event.movie);
    emit(RemovedFromFavorites(movies));
  }
}

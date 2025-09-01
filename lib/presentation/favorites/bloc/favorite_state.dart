part of 'favorite_bloc.dart';

sealed class FavoriteState extends Equatable {
  const FavoriteState();
  
  @override
  List<Object> get props => [];
}

final class FavoriteInitial extends FavoriteState {}

final class FavoriteMoviesLoading extends FavoriteState {}

class FavoriteMoviesLoaded extends FavoriteState {
  final List<MovieEntity> movies;

  const FavoriteMoviesLoaded(this.movies);

  @override
  List<Object> get props => [movies];
}

final class AddedToFavorites extends FavoriteMoviesLoaded {
  const AddedToFavorites(super.movies);
}

final class RemovedFromFavorites extends FavoriteMoviesLoaded {
  const RemovedFromFavorites(super.movies);
}

final class FavoriteMoviesError extends FavoriteState {
  final String message;

  const FavoriteMoviesError(this.message);

  @override
  List<Object> get props => [message];
}

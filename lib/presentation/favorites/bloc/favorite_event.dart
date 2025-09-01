part of 'favorite_bloc.dart';

sealed class FavoriteEvent extends Equatable {
  const FavoriteEvent();

  @override
  List<Object> get props => [];
}

final class LoadFavoriteMovies extends FavoriteEvent {}

final class AddToFavorites extends FavoriteEvent {
  final MovieEntity movie;

  const AddToFavorites(this.movie);

  @override
  List<Object> get props => [movie];
}

final class RemoveFromFavorites extends FavoriteEvent {
  final MovieEntity movie;

  const RemoveFromFavorites(this.movie);

  @override
  List<Object> get props => [movie];
}

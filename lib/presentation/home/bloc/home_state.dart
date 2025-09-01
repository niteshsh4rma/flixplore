part of 'home_bloc.dart';

sealed class HomeState extends Equatable {
  const HomeState();
}

final class HomeInitial extends HomeState {
  @override
  List<Object?> get props => [];
}

final class HomeLoading extends HomeState {
  const HomeLoading();

  @override
  List<Object?> get props => [];
}

final class HomeLoaded extends HomeState {
  final List<MovieEntity> playingMovies;
  final List<MovieEntity> popularMovies;

  const HomeLoaded({
    this.playingMovies = const [],
    this.popularMovies = const [],
  });

  @override
  List<Object?> get props => [
    playingMovies,
    popularMovies,
  ];
}

final class HomeError extends HomeState {
  const HomeError({
    this.error = '',
  });

  final String error;

  @override
  List<Object?> get props => [error];
}

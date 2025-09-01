part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

final class SearchInitial extends SearchState {}

final class SearchLoading extends SearchState {
  const SearchLoading();
}

final class SearchResultUpdated extends SearchState {
  const SearchResultUpdated(this.movies);

  final List<MovieEntity> movies;

  @override
  List<Object> get props => [movies];
}

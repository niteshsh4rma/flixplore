import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/use_cases/get_currently_playing_movies_use_case.dart';
import 'package:flixplore/domain/use_cases/get_popular_movies_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetCurrentlyPlayingMoviesUseCase getCurrentlyPlayingMoviesUseCase;
  final GetPopularMoviesUseCase getPopularMoviesUseCase;

  HomeBloc({
    required this.getCurrentlyPlayingMoviesUseCase,
    required this.getPopularMoviesUseCase,
  }) : super(HomeInitial()) {
    on<GetInitialData>(_getInitialData);
  }

  void _getInitialData(GetInitialData event, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    await Future.wait([
          getCurrentlyPlayingMoviesUseCase(page: 1),
          getPopularMoviesUseCase(),
        ])
        .then((results) {
          emit(
            HomeLoaded(
              playingMovies: results[0],
              popularMovies: results[1],
            ),
          );
        })
        .catchError(
          (error) {
            emit(
              HomeError(
                error: error != null ? error.toString() : 'Unknown error',
              ),
            );
          },
        );
  }
}

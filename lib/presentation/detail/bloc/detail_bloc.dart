import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/use_cases/get_movie_detail_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'detail_event.dart';
part 'detail_state.dart';

class DetailBloc extends Bloc<DetailEvent, DetailState> {
  final int movieId;
  final GetMovieDetailUseCase getMovieDetailUseCase;

  DetailBloc({
    required this.movieId,
    required this.getMovieDetailUseCase,
  }) : super(DetailInitial()) {
    on<GetDetailsEvent>(_onGetDetail);
  }

  void _onGetDetail(GetDetailsEvent event, Emitter<DetailState> emit) async {
    emit(DetailLoading());
    final movie = await getMovieDetailUseCase(movieId);
    if (movie != null) {
      emit(DetailLoaded(movie: movie));
    } else {
      emit(const DetailError(message: "Failed to fetch movie details"));
    }
  }
}

import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/domain/use_cases/get_movies_from_search_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:rxdart/rxdart.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GetMoviesFromSearchUseCase getMoviesFromSearchUseCase;

  SearchBloc({
    required this.getMoviesFromSearchUseCase,
  }) : super(SearchInitial()) {
    on<SearchQueryChanged>(
      _onSearchQueryChanged,
      transformer: (events, mapper) {
        return events.debounceTime(const Duration(milliseconds: 200)).switchMap(mapper);
      },
    );
  }

  void _onSearchQueryChanged(SearchQueryChanged event, Emitter<SearchState> emit) async {
    emit(const SearchLoading());
    final query = event.query.trim();
    final movies = await getMoviesFromSearchUseCase(query: query);
    emit(SearchResultUpdated(movies));
  }
}

import 'package:flixplore/domain/entities/image_resolution.dart';
import 'package:flixplore/domain/entities/movie_entity.dart';
import 'package:flixplore/presentation/search/bloc/search_bloc.dart';
import 'package:flixplore/presentation/shared/widgets/movie_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MovieSearchDelegate extends SearchDelegate<MovieEntity?> {
  final SearchBloc searchBloc;

  MovieSearchDelegate({required this.searchBloc});

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: const Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) => _buildWidgets(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildWidgets(context);

  Widget _buildWidgets(BuildContext context) {
    if (query.isNotEmpty) {
      searchBloc.add(SearchQueryChanged(query));
    }
    return BlocBuilder<SearchBloc, SearchState>(
      bloc: searchBloc,
      builder: (context, state) {
        if (state is SearchLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SearchResultUpdated) {
          final movies = state.movies;
          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return ListTile(
                leading: SizedBox(
                  height: 100,
                  width: 100,
                  child: MovieImageWidget(
                    imageUrl: movie.getPosterUrl(PosterSize.w154),
                  ),
                ),
                title: Text(movie.title),
                onTap: () {
                  close(context, movie);
                },
              );
            },
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

import 'package:flixplore/core/helpers/tmdb_endpoints.dart';
import 'package:flixplore/data/models/movie_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flixplore/domain/entities/image_resolution.dart';

class MovieEntity extends Equatable {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String? overview;

  const MovieEntity({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    this.overview,
  });

  factory MovieEntity.fromModel(MovieModel model) {
    return MovieEntity(
      id: model.id,
      title: model.title,
      posterPath: model.posterPath,
      backdropPath: model.backdropPath,
      overview: model.overview,
    );
  }

  factory MovieEntity.empty() {
    return const MovieEntity(id: -1, title: ' ');
  }

  MovieModel toModel() {
    return MovieModel(
      id: id,
      title: title,
      posterPath: posterPath,
      backdropPath: backdropPath,
      overview: overview,
    );
  }

  String? getPosterUrl(PosterSize resolution) {
    if (posterPath == null) return null;
    return '${TmdbEndpoints.imageUrl}${resolution.name}$posterPath';
  }

  String? getBackdropUrl(BackdropSize resolution) {
    if (backdropPath == null) return null;
    final path = '${TmdbEndpoints.imageUrl}${resolution.name}$backdropPath';
    return path;
  }

  @override
  List<Object?> get props => [
    id,
    title,
    posterPath,
    backdropPath,
    overview,
  ];
}

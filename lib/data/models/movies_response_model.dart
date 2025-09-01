import 'package:flixplore/data/models/movie_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'movies_response_model.g.dart';

@JsonSerializable()
class MoviesResponseModel {
  final List<MovieModel> results;

  MoviesResponseModel({required this.results});

  factory MoviesResponseModel.fromJson(Map<String, dynamic> json) => _$MoviesResponseModelFromJson(
    json,
  );

  Map<String, dynamic> toJson() => _$MoviesResponseModelToJson(this);
}

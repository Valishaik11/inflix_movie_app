import '../models/movie.dart';

abstract class MovieState {}


class MovieInitial extends MovieState {}


class MovieLoading extends MovieState {}


class MovieLoaded extends MovieState {
  final List<Movie> trending;
  final List<Movie> topRated;
  final List<Movie> upcoming;

  MovieLoaded({
    required this.trending,
    required this.topRated,
    required this.upcoming,
  });
}


class MovieError extends MovieState {
  final String message;
  MovieError(this.message);
}
import '../models/movie.dart';

abstract class MovieState {}


class MovieInitial extends MovieState {} // starting


class MovieLoading extends MovieState {} // before the api calls


class MovieLoaded extends MovieState {   //after data is loaded
  final List<Movie> trending;
  final List<Movie> topRated;
  final List<Movie> upcoming;

  MovieLoaded({
    required this.trending,
    required this.topRated,
    required this.upcoming,
  });
}


class MovieError extends MovieState {   //if we have any issues
  final String message;
  MovieError(this.message);
}
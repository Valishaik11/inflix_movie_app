import 'package:movie_app/models/movie.dart';

abstract class FavoritesState {
  final List<Movie> favorites;
  FavoritesState({required this.favorites});
}


class FavoritesInitial extends FavoritesState {
  FavoritesInitial() : super(favorites: []);
}


class FavoritesUpdated extends FavoritesState {
  FavoritesUpdated(List<Movie> favorites) : super(favorites: favorites);
}
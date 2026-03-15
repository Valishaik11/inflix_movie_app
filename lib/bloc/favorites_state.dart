import 'package:movie_app/models/movie.dart';

abstract class FavoritesState {
  final List<Movie> favorites;
  FavoritesState({required this.favorites});
}

// App start ayinappudu empty list tho modalavthundi
class FavoritesInitial extends FavoritesState {
  FavoritesInitial() : super(favorites: []);
}

// Data load ayina leda update ayina ee state use chestham
class FavoritesUpdated extends FavoritesState {
  FavoritesUpdated(List<Movie> favorites) : super(favorites: favorites);
}
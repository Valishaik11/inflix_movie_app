import 'package:movie_app/models/movie.dart';

abstract class FavoritesEvent {}

class LoadFavorites extends FavoritesEvent {}

class ToggleFavorite extends FavoritesEvent {
  final Movie movie;
  ToggleFavorite(this.movie);
}
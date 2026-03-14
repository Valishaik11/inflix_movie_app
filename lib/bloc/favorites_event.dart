import 'package:movie_app/models/movie.dart';

abstract class FavoritesEvent {}

class ToggleFavorite extends FavoritesEvent {
  final Movie movie;
  ToggleFavorite(this.movie);
}

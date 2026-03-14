
import 'favorites_event.dart';
import 'favorites_state.dart';
import 'package:movie_app/models/movie.dart';
import 'favorites_event.dart';
import 'favorites_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  FavoritesBloc() : super(FavoritesInitial()) {


    on<ToggleFavorite>((event, emit) {

      final List<Movie> currentList = List.from(state.favorites);

      // Check if movie already exists
      bool isExist = currentList.any((m) => m.title == event.movie.title);

      if (isExist) {
        currentList.removeWhere((m) => m.title == event.movie.title);
      } else {
        currentList.add(event.movie);
      }


      emit(FavoritesUpdated(currentList));
    });


  }
}
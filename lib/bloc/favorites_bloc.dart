import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/movie.dart';


import 'favorites_event.dart';
import 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  static const String _prefKey = 'user_favorites';


  FavoritesBloc() : super(FavoritesInitial()) {

    on<LoadFavorites>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonString = prefs.getString(_prefKey);

      if (jsonString != null) {
        try {
          final List<dynamic> decoded = json.decode(jsonString);
          final List<Movie> loadedMovies = decoded.map((item) => Movie.fromJson(item)).toList();


          emit(FavoritesUpdated(loadedMovies));
        } catch (e) {
          emit(FavoritesUpdated([]));
        }
      } else {
        emit(FavoritesUpdated([]));
      }
    });


    on<ToggleFavorite>((event, emit) async {
      // Current list copy
      final List<Movie> updatedList = List.from(state.favorites);


      bool exists = updatedList.any((m) => m.title == event.movie.title);

      if (exists) {
        updatedList.removeWhere((m) => m.title == event.movie.title);
      } else {
        updatedList.add(event.movie);
      }


      final prefs = await SharedPreferences.getInstance();
      final String encodedData = json.encode(updatedList.map((m) => m.toJson()).toList());
      await prefs.setString(_prefKey, encodedData);


      emit(FavoritesUpdated(updatedList));
    });
  }
}
import 'package:flutter_bloc/flutter_bloc.dart'; // CRITICAL IMPORT
import 'package:movie_app/api/api.dart';
import 'movie_events.dart';
import 'movie_state.dart';

class MovieBloc extends Bloc<MovieEvent, MovieState> {
  final Api _api = Api();

  MovieBloc() : super(MovieInitial()) {
    on<FetchHomeMovies>((event, emit) async {
      emit(MovieLoading());
      try {
        final trending = await _api.getTrendingMovies();
        final topRated = await _api.getTopRatedMovies();
        final upcoming = await _api.getupComingMovies();

        emit(MovieLoaded(
          trending: trending,
          topRated: topRated,
          upcoming: upcoming,
        ));
      } catch (e) {
        emit(MovieError(e.toString()));
      }
    });
  }
}
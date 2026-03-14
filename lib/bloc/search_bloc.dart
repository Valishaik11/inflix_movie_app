// search_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/api/api.dart';
import 'package:movie_app/bloc/search_event.dart';
import 'package:movie_app/bloc/search_state.dart';
class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final Api _api = Api();

  SearchBloc() : super(SearchInitial()) {
    on<OnQueryChanged>((event, emit) async {
      if (event.query.isEmpty) {
        emit(SearchInitial());
        return;
      }

      emit(SearchLoading());

      try {
        final movies = await _api.searchMovies(event.query);
        emit(SearchLoaded(movies));
      } catch (e) {
        emit(SearchError("Failed to fetch movies"));
      }
    });
  }
}
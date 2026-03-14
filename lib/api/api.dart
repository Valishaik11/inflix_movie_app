import 'package:movie_app/constants/constants.dart';
import 'package:movie_app/models/movie.dart';
import 'package:http/http.dart' as http;
import 'dart:convert'; // This gives you access to json.decode

class Api {
  static const _trendingUrl = 'https://api.themoviedb.org/3/movie/popular?api_key=${Constants
      .apiKey}';
  static const _topRatedUrl = 'https://api.themoviedb.org/3/movie/top_rated?api_key=${Constants
      .apiKey}';
  static const _upComingUrl = 'https://api.themoviedb.org/3/movie/upcoming?api_key=${Constants
      .apiKey}';


  Future<List<Movie>> getTrendingMovies() async {
    final response = await http.get(Uri.parse(_trendingUrl));
    if (response.statusCode == 200) {
      final decodedData = json.decode(response.body)['results'] as List;
      return decodedData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Something Happened');
    }
  }


  Future<List<Movie>> getTopRatedMovies() async {
    final response = await http.get(Uri.parse(_topRatedUrl));
    if (response.statusCode == 200) {
      final decodedData = json.decode(response.body)['results'] as List;
      return decodedData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Something Happened');
    }
  }

  Future<List<Movie>> getupComingMovies() async {
    final response = await http.get(Uri.parse(_upComingUrl));
    if (response.statusCode == 200) {
      final decodedData = json.decode(response.body)['results'] as List;
      return decodedData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Something Happened');
    }
  }

  Future<List<Movie>> searchMovies(String query) async {

    final response = await http.get(
      Uri.parse(
          'https://api.themoviedb.org/3/search/movie?api_key=${Constants.apiKey}&query=$query'
      ),
    );

    if (response.statusCode == 200) {
      final decodedData = json.decode(response.body)['results'] as List;


      return decodedData.map((m) => Movie.fromJson(m)).toList();
    } else {
      throw Exception('Failed to search movies');
    }
  }

}


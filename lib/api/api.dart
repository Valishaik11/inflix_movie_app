
import 'package:movie_app/models/movie.dart';
import 'package:movie_app/constants/constants.dart';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Api {
  static const _trendingUrl = 'https://api.themoviedb.org/3/trending/movie/day?api_key=${Constants.apiKey}';
  static const _topRatedUrl = 'https://api.themoviedb.org/3/movie/top_rated?api_key=${Constants.apiKey}';
  static const _upComingUrl = 'https://api.themoviedb.org/3/movie/popular?api_key=${Constants.apiKey}';

  // 1. Private Helper (This does the heavy lifting)
  Future<List<Movie>> _getMovies(String url) async {
    int retryCount = 0;
    const int maxRetries = 3;

    while (retryCount < maxRetries) {
      try {
        final response = await http.get(
          Uri.parse(url),
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ).timeout(const Duration(seconds: 10));

        if (response.statusCode == 200) {
          final decodedData = json.decode(response.body)['results'] as List;
          return decodedData.map((movie) => Movie.fromJson(movie)).toList();
        } else {
          throw Exception('Server Error: ${response.statusCode}');
        }
      } catch (e) {
        retryCount++;
        await Future.delayed(Duration(milliseconds: 500 * retryCount));
        if (retryCount >= maxRetries) throw e;
      }
    }
    return [];
  }

  // 2. PUBLIC METHODS (These MUST be inside the Api class braces)
  Future<List<Movie>> getTrendingMovies() async {
    return await _getMovies(_trendingUrl);
  }

  Future<List<Movie>> getTopRatedMovies() async {
    return await _getMovies(_topRatedUrl);
  }

  Future<List<Movie>> getupComingMovies() async {
    return await _getMovies(_upComingUrl);
  }

  Future<List<Movie>> searchMovies(String query) async {
    final url = 'https://api.themoviedb.org/3/search/movie?api_key=${Constants.apiKey}&query=${Uri.encodeComponent(query)}';
    return await _getMovies(url);
  }
}
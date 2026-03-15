class Movie {
  String title;
  String backDropPath;
  String originalTitle;
  String overview;
  String posterPath;
  String releaseDate;
  double voteAverage;

  Movie({
    required this.title,
    required this.backDropPath,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.releaseDate,
    required this.voteAverage,
  });


  factory Movie.fromJson(Map<String, dynamic> json) { // convert raw data into movie object
    return Movie(
      title: json["title"] ?? "No Title",
      backDropPath: json["backdrop_path"] ?? "",
      originalTitle: json["original_title"] ?? "No Title",
      overview: json["overview"] ?? "No Overview",
      posterPath: json["poster_path"] ?? "",
      releaseDate: json["release_date"] ?? "Unknown",
      voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
    );
  }

  // ADD THIS: Converts Movie object back to a Map for saving
  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "backdrop_path": backDropPath,
      "original_title": originalTitle,
      "overview": overview,
      "poster_path": posterPath,
      "release_date": releaseDate,
      "vote_average": voteAverage,
    };
  }
}
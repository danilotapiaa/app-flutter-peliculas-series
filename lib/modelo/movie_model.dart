class MovieModel {
  final String title;
  final String year;
  final String poster;
  final String actors;

  MovieModel({
    required this.title,
    required this.year,
    required this.poster,
    required this.actors,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      title: json['#TITLE'] ?? '',
      year: json['#YEAR']?.toString() ?? '',
      poster: json['#IMG_POSTER'] ?? '',
      actors: json['#ACTORS'] ?? '',
    );
  }
}


import 'dart:convert';

Peliculas peliculaFromJson(String str) => Peliculas.fromJson(json.decode(str));
String peliculaToJson(Peliculas data) => json.encode(data.toJson());

class Peliculas {
  Peliculas({
    this.data,
  });

  Data? data;

  factory Peliculas.fromJson(Map<String, dynamic> json) => Peliculas(
        data: Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "data": data?.toJson(),
      };
}

class Data {
  String title;
  String imageUrl;
  int episodes;
  int year;
  String synopsis;

  Data({
    required this.title,
    required this.imageUrl,
    required this.episodes,
    required this.synopsis,
    required this.year,
  });

  factory Data.fromJson(Map<String, dynamic> json) {
    final images = json['images'];
    final jpg = images != null ? images['jpg'] : null;
    final imageUrl = jpg != null ? jpg['image_url'] ?? '' : '';

    return Data(
      title: json['title'] ?? '',
      imageUrl: imageUrl,
      episodes: json['episodes'] ?? 0,
      synopsis: json['synopsis'] ?? '',
      year: json['year'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "title": title,
        "image_url": imageUrl,
        "episodes": episodes,
        "synopsis": synopsis,
        "year": year,
      };
}
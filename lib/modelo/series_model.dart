import 'dart:convert';

SeriesList seriesListFromJson(String str) =>
    SeriesList.fromJson(json.decode(str));

String seriesListToJson(SeriesList data) => json.encode(data.toJson());

class SeriesList {
  SeriesList({
    required this.data,
  });

  List<Series> data;

  factory SeriesList.fromJson(Map<String, dynamic> json) => SeriesList(
        data: List<Series>.from(json["data"].map((x) => Series.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "data": List<dynamic>.from(data.map((x) => x.toJson())),
      };
}

class Series {
  Series({
    required this.title,
    required this.imageUrl,
  });

  String title;
  String imageUrl;

  factory Series.fromJson(Map<String, dynamic> json) => Series(
        title: json["title"] ?? '',
        imageUrl: json["images"]["jpg"]["image_url"] ?? '',
      );

  Map<String, dynamic> toJson() => {
        "title": title,
        "image_url": imageUrl,
      };
}
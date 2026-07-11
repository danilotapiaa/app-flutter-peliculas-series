import 'dart:convert';

import 'dart:developer' as developer;
import 'package:http/http.dart' as http;
import 'package:lab1p2/modelo/pelicula_model.dart';
import 'package:lab1p2/modelo/series_model.dart';

import '../modelo/movie_model.dart';


class PeliculaService{
PeliculaService();

Future<List<Peliculas>?> getPeliculas() async {
List<Peliculas> result = [];

try
{
    var url = Uri.https('api.jikan.moe','v4/anime/48391');
    //https://api.jikan.moe/v4/anime/22043,30
    var response = await http.get(url);

    if(response.statusCode == 200)
    {
        if(response.body.isEmpty)
        {
          return result;
        }
        else
        {

          

           Map<String, dynamic>ListBody = jsonDecode(response.body);
           //developer.log(response.body);
          var objPelicula = Peliculas.fromJson(ListBody);
          result.add(objPelicula);
        }

         return result;
    }
    else
    {
      developer.log('Ocurrio un error #: ${response.statusCode} ');
    }
}
catch (ex)
{
    developer.log('Ocurrio un error :' + ex.toString());
}

}

Future<List<Series>?> getSeriesLista() async {
    List<Series> result = [];
    try {
      //var url = Uri.https('api.jikan.moe','v4/seasons/now');
      var url = Uri.https('api.jikan.moe','v4/seasons/2004/summer');
      var response = await http.get(url);
      if (response.statusCode == 200) {
        if (response.body.isEmpty) {
          return result;
        } else {
          developer.log('Conecto API');
          
            final decoded = json.decode(response.body);
            List<dynamic> listBody = decoded['data'];

            for (var item in listBody) {
              var newPelicula = Series.fromJson(item);
              result.add(newPelicula);
            }
          
        }
      } else {
        developer.log('Request failed with status: ${response.statusCode}.');
      }
      return result;
    } catch (ex) {
      developer.log(ex.toString());
      return null;
    }
  }

static const String baseUrl = "https://imdb.iamidiotareyoutoo.com";

static Future<List<MovieModel>> searchMovies(String query) async {
  final url = Uri.parse("$baseUrl/search?q=$query");

  final response = await http.get(url);

  if (response.statusCode != 200) {
    throw Exception("Error al consultar la API");
  }
  print(response);
  final data = jsonDecode(response.body);
  print(data);
  if (data["description"] == null) return [];

  // Convertir cada resultado en MovieModel
  List movies = data["description"];

  return movies.map((m) => MovieModel.fromJson(m)).toList();
}
}
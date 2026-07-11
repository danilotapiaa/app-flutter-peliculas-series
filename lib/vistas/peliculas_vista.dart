import 'package:flutter/material.dart';
import 'package:lab1p2/servicio/pelicula_servicio.dart';
import 'package:lab1p2/modelo/movie_model.dart';

class MovieSearchView extends StatefulWidget {
  const MovieSearchView({super.key});

  @override
  State<MovieSearchView> createState() => _MovieSearchViewState();
}

class _MovieSearchViewState extends State<MovieSearchView> {
  List<MovieModel> movies = [];
  bool loading = false;

  final TextEditingController _controller = TextEditingController();

  Future<void> search() async {
    setState(() => loading = true);

    try {
      final results = await PeliculaService.searchMovies(_controller.text);
      setState(() {
        movies = results;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Buscador de Películas"),
      ),
      body: Column(
        children: [
          // 🔍 Barra de búsqueda
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Buscar película...",
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => search(),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: search,
                  child: const Icon(Icons.search),
                ),
              ],
            ),
          ),

          // 📌 Indicador de carga
          if (loading)
            const Center(child: CircularProgressIndicator()),

          // 📌 Lista de resultados
          if (!loading)
            Expanded(
              child: movies.isEmpty
                  ? const Center(child: Text("No hay resultados"))
                  : ListView.builder(
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  final movie = movies[index];

                  return Card(
                    margin: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    child: ListTile(
                      leading: movie.poster.isNotEmpty
                          ? Image.network(
                        movie.poster,
                        width: 60,
                        fit: BoxFit.cover,
                      )
                          : const Icon(Icons.movie),
                      title: Text(movie.title),
                      subtitle: Text(
                        "Año: ${movie.year}\nActores: ${movie.actors}",
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

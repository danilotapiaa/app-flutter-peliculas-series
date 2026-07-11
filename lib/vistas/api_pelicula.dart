
import 'package:flutter/material.dart';
import 'package:lab1p2/modelo/pelicula_model.dart';
import 'package:lab1p2/servicio/pelicula_servicio.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'dart:developer' as developer;

class APIPelicula extends StatefulWidget {
  const APIPelicula({super.key});

  @override
  State<APIPelicula> createState() => _APIPeliculaState();
}

class _APIPeliculaState extends State<APIPelicula> {

  List<Peliculas>? _lista;

  //final linkVideo = "https://www.youtube.com/watch?v=fShlVhCfHig";
  final linkVideo = "https://youtu.be/fmJT_dm_g1s";
  late YoutubePlayerController  _yController;

loadPeliculas() async {
    PeliculaService service = PeliculaService();
    _lista = await service.getPeliculas();
     //String? trailerUrl = _lista![0].data?.trailerUrl;
     //developer.log('Trailer URL: $trailerUrl');
    
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    final VideoID = YoutubePlayer.convertUrlToId(linkVideo);
    _yController = YoutubePlayerController(
      initialVideoId: VideoID!,
      flags: const YoutubePlayerFlags(autoPlay: false)
    );
    loadPeliculas();
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: _lista == null
          ? const Center(
              child: SizedBox.square(
                  dimension: 50.0, child: CircularProgressIndicator()),
            )
          : ListView(
              children: _lista!
                  .map((e) =>
                     
                      Card(child: Column(children: [
                          ListTile(title: Text(e.data!.title.toString())),
                          Center(child: Image.network(e.data!.imageUrl
                          )),
                          Text("Año: "+ e.data!.year.toString()),
                          Text("Episodios: "+e.data!.episodes.toString()),
                          Text("Sinopsis: "),
                          Text(e.data!.synopsis.toString()),
                          YoutubePlayer(controller: _yController,
                          showVideoProgressIndicator: true,
                          onReady: () => debugPrint('Ready'),
                          bottomActions: [CurrentPosition(),
                          ProgressBar(isExpanded: true,
                          colors: const ProgressBarColors(
                            playedColor: Colors.amber,
                            handleColor: Colors.amberAccent
                          ),
                          ),
                          PlaybackSpeedButton(),
                          ],
                          ),
                          ElevatedButton(onPressed: (){}, child: Text('Ir Pagina'))
                      ],)
                      
                       ))
                  .toList(),
            ),
    );
  }
}
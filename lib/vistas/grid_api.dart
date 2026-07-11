

import 'package:flutter/material.dart';
import 'package:lab1p2/modelo/series_model.dart';
import 'package:lab1p2/servicio/pelicula_servicio.dart';


class GridAPI extends StatefulWidget {
  const GridAPI({super.key});

  @override
  State<GridAPI> createState() => _GridAPIState();
}

class _GridAPIState extends State<GridAPI> {

List<Series>? _lista;

  loadMantenimientos() async {
    PeliculaService service = PeliculaService();
    _lista = await service.getSeriesLista();
    
    if (mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    super.initState();
    loadMantenimientos();
  }

List<Series> items = [
    Series(
        title: "Default",
        imageUrl: ""
        ),
  ];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _lista == null
          ? const Center(child: Text("Descargando Series"))
          : _lista!.isEmpty
              ? const Center(child: Text("No hay Series"))
              : GridView.count(
                  crossAxisCount: 2,
                  children: _lista!
                      .map((data) => GestureDetector(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.all(16),
//            color: RandomColorModel().getColor(),
                              child: Column(
                                children: [
                                  Center(child: Image.network(data.imageUrl,
                                   width: 150,
                                  height: 150,
                                  )),
                                  Text(data.title.toString(),
                                      style: TextStyle(
                                          fontSize: 12, color: Colors.black),
                                      textAlign: TextAlign.center)
                                ],
                              ),
                            ),
                          ))
                      .toList(),
                ),
    );
  }
}
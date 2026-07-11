import 'package:flutter/material.dart';

class Caratula extends StatefulWidget {
  const Caratula({super.key});

  @override
  State<Caratula> createState() => _CaratulaState();
}

class _CaratulaState extends State<Caratula> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Color(0xFFE8D5C4),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Image.network(
              'https://srvcas.espe.edu.ec/authenticationendpoint/images/Espe-Angular-Logo.png',
              width: 350,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.error, size: 100, color: Color(0xFF8B6F47));
              },
            ),
            const SizedBox(height: 40),
            const Text(
              'Nombre: Danilo Josué Tapia Condorcana',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Nivel: Sexto',
              style: TextStyle(fontSize: 28),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

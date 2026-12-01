import 'package:flutter/material.dart';

// Logo + título + subtítulo de cada pantalla
class Encabezado extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final double altoLogo;

  const Encabezado({
    super.key,
    required this.titulo,
    required this.subtitulo,
    this.altoLogo = 120,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/images/logo.png', height: altoLogo),
        const SizedBox(height: 12),
        Text(
          titulo,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        Text(subtitulo, style: const TextStyle(fontSize: 13)),
      ],
    );
  }
}

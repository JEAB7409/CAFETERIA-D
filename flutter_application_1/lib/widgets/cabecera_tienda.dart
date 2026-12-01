import 'package:flutter/material.dart';

// Logo y saludo de la tienda
class CabeceraTienda extends StatelessWidget {
  final String nombre;
  const CabeceraTienda({super.key, required this.nombre});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(child: Image.asset('assets/images/logo.png', height: 60)),
        const SizedBox(height: 8),
        Text('Hola! $nombre', style: const TextStyle(fontSize: 26)),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../tema/colores.dart';

// Buscador con botón de filtros
class Buscador extends StatelessWidget {
  const Buscador({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        prefixIcon: const Icon(Icons.search, color: Colors.black54),
        suffixIcon: Container(
          margin: const EdgeInsets.all(5),
          decoration: const BoxDecoration(
            color: Colores.cafe,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.tune, color: Colors.white, size: 20),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
      ),
    );
  }
}

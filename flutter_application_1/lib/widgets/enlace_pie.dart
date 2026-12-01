import 'package:flutter/material.dart';
import '../tema/colores.dart';

// Texto con enlace dorado: "¿No tienes cuenta? Crear cuenta"
class EnlacePie extends StatelessWidget {
  final String pregunta;
  final String accion;
  final VoidCallback onTap;

  const EnlacePie({
    super.key,
    required this.pregunta,
    required this.accion,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('$pregunta '),
        GestureDetector(
          onTap: onTap,
          child: Text(accion, style: const TextStyle(color: Colores.dorado)),
        ),
      ],
    );
  }
}

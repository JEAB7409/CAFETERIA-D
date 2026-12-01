import 'package:flutter/material.dart';
import '../tema/colores.dart';

// Botón café con círculo dorado y flecha
class BotonPrincipal extends StatelessWidget {
  final String texto;
  final VoidCallback onPressed;
  final bool ancho; // true = ocupa todo el ancho
  final IconData icono;

  const BotonPrincipal({
    super.key,
    required this.texto,
    required this.onPressed,
    this.ancho = false,
    this.icono = Icons.arrow_forward,
  });

  @override
  Widget build(BuildContext context) {
    final etiqueta = Text(
      texto,
      textAlign: TextAlign.center,
      style: const TextStyle(color: Colors.white),
    );
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 6, 6, 6),
        decoration: BoxDecoration(
          color: Colores.cafe,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisSize: ancho ? MainAxisSize.max : MainAxisSize.min,
          children: [
            ancho ? Expanded(child: etiqueta) : etiqueta,
            const SizedBox(width: 14),
            // Círculo dorado con flecha
            CircleAvatar(
              backgroundColor: Colores.dorado,
              child: Icon(icono, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

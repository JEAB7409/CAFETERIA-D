import 'package:flutter/material.dart';
import '../tema/colores.dart';

// Barra inferior: tienda, carrito y perfil
class BarraInferior extends StatelessWidget {
  final int actual; // 0 tienda, 1 carrito, 2 perfil
  const BarraInferior({super.key, required this.actual});

  static const _iconos = ['nav_tienda', 'nav_carrito', 'nav_perfil'];
  static const _rutas = ['/tienda', '/carrito', '/cuenta'];

  void _ir(BuildContext context, int i) {
    if (i == actual) return;
    if (i == 2) {
      Navigator.pushNamed(context, _rutas[i]);
    } else {
      Navigator.pushReplacementNamed(context, _rutas[i]);
    }
  }

  Widget _boton(BuildContext context, int i) {
    final activo = i == actual;
    return GestureDetector(
      onTap: () => _ir(context, i),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: activo ? Colores.dorado : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          'assets/images/${_iconos[i]}.png',
          width: 24,
          color: activo ? Colors.white : Colors.black54,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [for (var i = 0; i < 3; i++) _boton(context, i)],
        ),
      ),
    );
  }
}

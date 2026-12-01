import 'package:flutter/material.dart';
import '../datos/productos.dart';
import '../tema/colores.dart';

// Tarjeta horizontal de bebida (imagen a la izquierda)
class TarjetaBebida extends StatelessWidget {
  final Producto producto;
  final bool activa;
  final VoidCallback onTap;

  const TarjetaBebida({
    super.key,
    required this.producto,
    required this.activa,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 170,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: activa ? Colores.cafe : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            Image.asset(producto.imagen, width: 56),
            const SizedBox(width: 10),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  producto.nombre,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: activa ? Colors.white : Colors.black87,
                  ),
                ),
                Text(
                  '\$${producto.precio.toStringAsFixed(2)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: activa ? Colors.white : Colores.dorado,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../datos/productos.dart';
import '../tema/colores.dart';

// Tarjeta vertical de café (imagen arriba)
class TarjetaCafe extends StatelessWidget {
  final Producto producto;
  final bool activa;
  final VoidCallback onTap;

  const TarjetaCafe({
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
        width: 115,
        margin: const EdgeInsets.only(right: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: activa ? Colores.cafe : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Image.asset(producto.imagen, height: 80),
            const SizedBox(height: 6),
            Text(
              producto.nombre,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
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
      ),
    );
  }
}

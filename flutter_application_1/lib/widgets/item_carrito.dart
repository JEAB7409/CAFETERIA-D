import 'package:flutter/material.dart';
import '../datos/carrito_estado.dart';
import 'contador.dart';

// Fila del carrito: imagen, nombre, opciones, cantidad y precio
class ItemCarrito extends StatelessWidget {
  final ItemPedido item;
  const ItemCarrito({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Row(
        children: [
          Image.asset(item.producto.imagen, width: 64),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.producto.nombre, style: const TextStyle(fontSize: 16)),
                if (item.opciones.isNotEmpty)
                  Text(item.opciones.join(', '),
                      style: const TextStyle(fontSize: 11, color: Colors.black54)),
                const SizedBox(height: 6),
                Contador(
                  cantidad: item.cantidad,
                  onCambio: (n) => cambiarCantidad(item, n),
                ),
              ],
            ),
          ),
          Text(
            '\$${item.total.toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

// Botones - y + con la cantidad en medio
class Contador extends StatelessWidget {
  final int cantidad;
  final ValueChanged<int> onCambio;

  const Contador({super.key, required this.cantidad, required this.onCambio});

  Widget _boton(IconData icono, int cambio) {
    return GestureDetector(
      onTap: () => onCambio(cantidad + cambio),
      child: CircleAvatar(
        radius: 13,
        backgroundColor: const Color(0xFFE6E0DA),
        child: Icon(icono, size: 16, color: Colors.black87),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Con 1 pieza, el botón elimina el producto
        _boton(cantidad == 1 ? Icons.delete_outline : Icons.remove, -1),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text('$cantidad', style: const TextStyle(fontSize: 16)),
        ),
        _boton(Icons.add, 1),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import '../datos/carrito_estado.dart';
import 'boton_principal.dart';
import 'resumen_pedido.dart';

// Resumen, botón "Realizar pedido" y nota de impuestos
class PieCarrito extends StatelessWidget {
  final List<ItemPedido> items;
  const PieCarrito({super.key, required this.items});

  void _pedir(BuildContext context) {
    if (items.isEmpty) return; // nada que pedir
    vaciar();
    Navigator.pushNamed(context, '/pedido');
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = items.fold(0.0, (s, i) => s + i.total);
    return Column(
      children: [
        ResumenPedido(subtotal: subtotal, envio: items.isEmpty ? 0 : 5),
        const SizedBox(height: 16),
        BotonPrincipal(
          texto: 'REALIZAR PEDIDO',
          ancho: true,
          onPressed: () => _pedir(context),
        ),
        const SizedBox(height: 6),
        const Text(
          'Todos los precios incluyen impuestos',
          style: TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}

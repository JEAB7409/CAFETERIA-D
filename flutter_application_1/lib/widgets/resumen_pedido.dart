import 'package:flutter/material.dart';

// Subtotal, envío y total del pedido
class ResumenPedido extends StatelessWidget {
  final double subtotal;
  final double envio;

  const ResumenPedido({super.key, required this.subtotal, required this.envio});

  Widget _fila(String texto, double valor, {bool negrita = false}) {
    final estilo = TextStyle(
      fontSize: 16,
      fontWeight: negrita ? FontWeight.bold : FontWeight.normal,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(texto, style: estilo),
        Text('\$${valor.toStringAsFixed(2)}', style: estilo),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Resumen del Pedido',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        _fila('Subtotal:', subtotal),
        _fila('Envío:', envio),
        _fila('Total:', subtotal + envio, negrita: true),
      ],
    );
  }
}

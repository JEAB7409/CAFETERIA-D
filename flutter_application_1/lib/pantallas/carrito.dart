import 'package:flutter/material.dart';
import '../datos/carrito_estado.dart';
import '../widgets/barra_inferior.dart';
import '../widgets/item_carrito.dart';
import '../widgets/pie_carrito.dart';

// Pantalla del carrito
class Carrito extends StatelessWidget {
  const Carrito({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BarraInferior(actual: 1),
      body: SafeArea(
        // Se redibuja cuando cambia el carrito
        child: ValueListenableBuilder<List<ItemPedido>>(
          valueListenable: carrito,
          builder: (_, items, __) => Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Mi Carrito',
                    style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Expanded(
                  child: items.isEmpty
                      ? const Center(child: Text('Tu carrito está vacío'))
                      : ListView(children: [
                          for (final i in items) ItemCarrito(item: i),
                        ]),
                ),
                PieCarrito(items: items),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

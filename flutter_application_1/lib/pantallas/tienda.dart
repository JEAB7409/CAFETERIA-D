import 'package:flutter/material.dart';
import '../datos/productos.dart';
import '../widgets/barra_inferior.dart';
import '../widgets/buscador.dart';
import '../widgets/cabecera_tienda.dart';
import '../widgets/fila_productos.dart';

// Pantalla principal de la tienda
class Tienda extends StatelessWidget {
  const Tienda({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BarraInferior(actual: 0),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: const [
            CabeceraTienda(nombre: 'Fulanito'),
            SizedBox(height: 16),
            Buscador(),
            SizedBox(height: 24),
            FilaProductos(titulo: 'Cafés', productos: cafes, vertical: true),
            SizedBox(height: 20),
            FilaProductos(titulo: 'Bebidas frías', productos: frias),
            SizedBox(height: 20),
            FilaProductos(titulo: 'Bebidas embotelladas', productos: embotelladas),
          ],
        ),
      ),
    );
  }
}

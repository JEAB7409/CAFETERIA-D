import 'package:flutter/material.dart';
import '../datos/carrito_estado.dart';
import '../datos/opciones.dart';
import '../datos/productos.dart';
import '../tema/colores.dart';
import 'boton_principal.dart';

class HojaOpciones extends StatefulWidget {
  final Producto producto;
  const HojaOpciones({super.key, required this.producto});

  @override
  State<HojaOpciones> createState() => _HojaOpcionesState();
}

class _HojaOpcionesState extends State<HojaOpciones> {
  final elegidas = <String>[]; // opciones marcadas

  void _marcar(String o, bool marcada) {
    setState(() => marcada ? elegidas.add(o) : elegidas.remove(o));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.producto.nombre,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            for (final o in opcionesCafe)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                activeColor: Colores.dorado,
                title: Text(o),
                value: elegidas.contains(o),
                onChanged: (v) => _marcar(o, v!),
              ),
            const SizedBox(height: 12),
            BotonPrincipal(
              texto: 'AGREGAR AL CARRITO',
              ancho: true,
              icono: Icons.add,
              onPressed: () {
                agregar(widget.producto, elegidas);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../datos/productos.dart';
import 'hoja_opciones.dart';

// Abre el menú desplegable de opciones del producto
void mostrarOpciones(BuildContext context, Producto p) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => HojaOpciones(producto: p),
  );
}

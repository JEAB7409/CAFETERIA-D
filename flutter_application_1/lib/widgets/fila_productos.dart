import 'package:flutter/material.dart';
import '../datos/productos.dart';
import 'menu_opciones.dart';
import 'tarjeta_bebida.dart';
import 'tarjeta_cafe.dart';

// Título + lista horizontal de productos
class FilaProductos extends StatefulWidget {
  final String titulo;
  final List<Producto> productos;
  final bool vertical; // true = tarjetas de café

  const FilaProductos({
    super.key,
    required this.titulo,
    required this.productos,
    this.vertical = false,
  });

  @override
  State<FilaProductos> createState() => _FilaProductosState();
}

class _FilaProductosState extends State<FilaProductos> {
  int? elegido; // tarjeta marcada

  @override
  Widget build(BuildContext context) {
    final p = widget.productos;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.titulo, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        SizedBox(
          height: widget.vertical ? 150 : 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: p.length,
            itemBuilder: (_, i) {
              void tocar() {
                setState(() => elegido = i);
                mostrarOpciones(context, p[i]);
              }
              return widget.vertical
                  ? TarjetaCafe(producto: p[i], activa: elegido == i, onTap: tocar)
                  : TarjetaBebida(producto: p[i], activa: elegido == i, onTap: tocar);
            },
          ),
        ),
      ],
    );
  }
}

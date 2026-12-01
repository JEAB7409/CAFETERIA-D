import 'package:flutter/foundation.dart';
import 'productos.dart';

// Producto del carrito con sus opciones y cantidad
class ItemPedido {
  final Producto producto;
  final List<String> opciones;
  int cantidad;

  ItemPedido(this.producto, this.opciones, this.cantidad);

  double get total => producto.precio * cantidad;
}

// Carrito compartido entre pantallas
final carrito = ValueNotifier<List<ItemPedido>>([]);

// Agrega un producto (si ya existe igual, suma 1)
void agregar(Producto p, List<String> opciones) {
  final ops = [...opciones]..sort();
  for (final i in carrito.value) {
    if (i.producto == p && listEquals(i.opciones, ops)) {
      return cambiarCantidad(i, i.cantidad + 1);
    }
  }
  carrito.value = [...carrito.value, ItemPedido(p, ops, 1)];
}

// Cambia la cantidad; con menos de 1 lo elimina
void cambiarCantidad(ItemPedido item, int n) {
  item.cantidad = n;
  carrito.value = [
    for (final i in carrito.value)
      if (i.cantidad >= 1) i,
  ];
}

// Vacía el carrito
void vaciar() => carrito.value = [];

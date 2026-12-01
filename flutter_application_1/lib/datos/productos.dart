// Producto de la tienda
class Producto {
  final String nombre;
  final double precio;
  final String imagen;
  const Producto(this.nombre, this.precio, this.imagen);
}

const _r = 'assets/images/';

// Productos de ejemplo (cambia nombres y precios aquí)
const cafes = [
  Producto('Café Latte', 85, '${_r}cafe_latte.png'),
  Producto('Matcha Latte', 22, '${_r}cafe_bigcup.png'),
  Producto('Red Eye Coffee', 60, '${_r}cafe_redeye.png'),
];

const frias = [
  Producto('Coffee', 22, '${_r}cafe_bigcup.png'),
  Producto('Coffee', 85, '${_r}cafe_negro.png'),
];

const embotelladas = [
  Producto('Coffee', 85, '${_r}cafe_bigcup.png'),
  Producto('Coffee', 22, '${_r}cafe_negro.png'),
];

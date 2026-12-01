import 'package:flutter/material.dart';
import 'pantallas/bienvenida.dart';
import 'pantallas/carrito.dart';
import 'pantallas/cuenta.dart';
import 'pantallas/inicio_sesion.dart';
import 'pantallas/pedido_realizado.dart';
import 'pantallas/registro.dart';
import 'pantallas/tienda.dart';
import 'tema/colores.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(scaffoldBackgroundColor: Colores.fondo),
      // Rutas de las pantallas
      routes: {
        '/': (_) => const Bienvenida(),
        '/login': (_) => const InicioSesion(),
        '/registro': (_) => const Registro(),
        '/tienda': (_) => const Tienda(),
        '/carrito': (_) => const Carrito(),
        '/cuenta': (_) => const Cuenta(),
        '/pedido': (_) => const PedidoRealizado(),
      },
    );
  }
}

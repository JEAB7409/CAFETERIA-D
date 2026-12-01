import 'package:flutter/material.dart';
import '../widgets/boton_principal.dart';

// Pantalla de pedido realizado
class PedidoRealizado extends StatelessWidget {
  const PedidoRealizado({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 20),
              Image.asset('assets/images/logo.png', height: 280),
              const Text(
                '¡Pedido realizado, pase a recogerlo al establecimiento!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 28),
              ),
              BotonPrincipal(
                texto: 'REGRESAR',
                icono: Icons.arrow_back,
                // Vuelve a la tienda y limpia el historial
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                    context, '/tienda', (_) => false),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

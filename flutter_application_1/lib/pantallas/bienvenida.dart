import 'package:flutter/material.dart';
import '../widgets/boton_principal.dart';

// Pantalla de bienvenida
class Bienvenida extends StatelessWidget {
  const Bienvenida({super.key});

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
                '¡Encuentra tu Sabor Favorito de Café!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30),
              ),
              BotonPrincipal(
                texto: 'COMENZAR',
                // Ir a inicio de sesión
                onPressed: () => Navigator.pushNamed(context, '/login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../widgets/boton_principal.dart';
import '../widgets/cabecera_cuenta.dart';
import '../widgets/campos_cuenta.dart';
import '../widgets/seguridad.dart';

// Pantalla de detalles de la cuenta
class Cuenta extends StatelessWidget {
  const Cuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const CabeceraCuenta(),
              const SizedBox(height: 16),
              const CamposCuenta(),
              const SizedBox(height: 20),
              const Seguridad(),
              const SizedBox(height: 20),
              BotonPrincipal(
                texto: 'GUARDAR CAMBIOS',
                ancho: true,
                onPressed: () {}, // pendiente: guardar
              ),
              const SizedBox(height: 8),
              const Text('Miembro desde Enero 2024', style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ),
    );
  }
}

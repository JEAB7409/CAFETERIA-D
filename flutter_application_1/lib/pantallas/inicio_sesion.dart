import 'package:flutter/material.dart';
import '../tema/colores.dart';
import '../widgets/boton_principal.dart';
import '../widgets/campo_password.dart';
import '../widgets/campo_texto.dart';
import '../widgets/encabezado.dart';
import '../widgets/enlace_pie.dart';

// Pantalla de inicio de sesión
class InicioSesion extends StatelessWidget {
  const InicioSesion({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Encabezado(
                titulo: 'Iniciar Sesión',
                subtitulo: '¡Ya nos conocemos!',
              ),
              const SizedBox(height: 30),
              const CampoTexto(
                etiqueta: 'NUMERO TELEFONICO',
                icono: 'assets/images/ico_telefono.png',
                tipo: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              const CampoPassword(etiqueta: 'CONTRASEÑA'),
              TextButton(
                onPressed: () {}, // pendiente
                child: const Text('¿Olvidaste tu contraseña?',
                    style: TextStyle(color: Colores.dorado)),
              ),
              const SizedBox(height: 40),
              BotonPrincipal(
                texto: 'INICIAR SESION',
                ancho: true,
                onPressed: () => Navigator.pushReplacementNamed(context, '/tienda'),
              ),
              const SizedBox(height: 16),
              EnlacePie(
                pregunta: '¿No tienes cuenta?',
                accion: 'Crear cuenta',
                onTap: () => Navigator.pushReplacementNamed(context, '/registro'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

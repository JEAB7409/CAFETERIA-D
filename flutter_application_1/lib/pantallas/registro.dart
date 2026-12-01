import 'package:flutter/material.dart';
import '../widgets/boton_principal.dart';
import '../widgets/campo_password.dart';
import '../widgets/campo_texto.dart';
import '../widgets/encabezado.dart';
import '../widgets/enlace_pie.dart';

// Pantalla de registro
class Registro extends StatelessWidget {
  const Registro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const Encabezado(
                titulo: 'Registrarse',
                subtitulo: 'Vamos a crearte una cuenta',
                altoLogo: 80,
              ),
              const SizedBox(height: 24),
              const CampoTexto(
                etiqueta: 'NOMBRE',
                icono: 'assets/images/ico_usuario.png',
              ),
              const SizedBox(height: 16),
              const CampoTexto(
                etiqueta: 'NUMERO TELEFONICO',
                icono: 'assets/images/ico_telefono.png',
                tipo: TextInputType.phone,
              ),
              const SizedBox(height: 16),
              const CampoPassword(etiqueta: 'CONTRASEÑA'),
              const SizedBox(height: 16),
              const CampoPassword(etiqueta: 'CONFIRMAR CONTRASEÑA'),
              const SizedBox(height: 32),
              BotonPrincipal(
                texto: 'REGISTRASE',
                ancho: true,
                onPressed: () => Navigator.pushReplacementNamed(context, '/tienda'),
              ),
              const SizedBox(height: 16),
              EnlacePie(
                pregunta: '¿Ya tienes cuenta?',
                accion: 'Inicia sesión',
                onTap: () => Navigator.pushReplacementNamed(context, '/login'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

// Sección "Seguridad" con sus opciones
class Seguridad extends StatelessWidget {
  const Seguridad({super.key});

  Widget _fila(String texto) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(texto),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {}, // pendiente
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Seguridad',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        _fila('Cambiar Contraseña'),
        _fila('Métodos de Pago'),
      ],
    );
  }
}

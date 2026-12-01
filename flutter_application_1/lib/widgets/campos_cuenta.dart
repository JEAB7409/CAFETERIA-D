import 'package:flutter/material.dart';
import 'campo_texto.dart';

// Campos con los datos de la cuenta (valores de ejemplo)
class CamposCuenta extends StatelessWidget {
  const CamposCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      spacing: 14,
      children: [
        CampoTexto(etiqueta: 'NOMBRE', valor: 'Fulanito'),
        CampoTexto(
          etiqueta: 'NÚMERO TELEFÓNICO',
          valor: '9841012345',
          tipo: TextInputType.phone,
        ),
        CampoTexto(
          etiqueta: 'CORREO ELECTRÓNICO',
          valor: 'fulanito@cafe.com',
          tipo: TextInputType.emailAddress,
        ),
        CampoTexto(etiqueta: 'DIRECCIÓN DE ENVÍO', valor: 'Calle Cafe 123, Ciudad'),
      ],
    );
  }
}

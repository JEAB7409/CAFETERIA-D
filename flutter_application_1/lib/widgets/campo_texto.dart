import 'package:flutter/material.dart';
import 'deco_campo.dart';

// Campo de texto con icono (nombre, teléfono)
class CampoTexto extends StatelessWidget {
  final String etiqueta;
  final String? icono; // ruta del asset (opcional)
  final String? valor; // texto inicial (opcional)
  final TextInputType tipo;

  const CampoTexto({
    super.key,
    required this.etiqueta,
    this.icono,
    this.valor,
    this.tipo = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: valor,
      keyboardType: tipo,
      decoration: decoCampo(etiqueta, icono),
    );
  }
}

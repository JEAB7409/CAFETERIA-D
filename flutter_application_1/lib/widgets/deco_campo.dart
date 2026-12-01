import 'package:flutter/material.dart';
import '../tema/colores.dart';

// Estilo común de los campos de texto
InputDecoration decoCampo(String etiqueta, String? icono, {Widget? sufijo}) {
  final borde = OutlineInputBorder(
    borderRadius: BorderRadius.circular(14),
    borderSide: const BorderSide(color: Colors.black12),
  );
  return InputDecoration(
    labelText: etiqueta,
    // Icono (imagen) a la izquierda, si hay
    prefixIcon: icono == null
        ? null
        : Padding(
            padding: const EdgeInsets.all(12),
            child: Image.asset(icono, width: 20),
          ),
    suffixIcon: sufijo,
    border: borde,
    enabledBorder: borde,
    focusedBorder: borde.copyWith(
      borderSide: const BorderSide(color: Colores.dorado),
    ),
  );
}

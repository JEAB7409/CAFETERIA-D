import 'package:flutter/material.dart';
import 'deco_campo.dart';

// Campo de contraseña con ojo para mostrar/ocultar
class CampoPassword extends StatefulWidget {
  final String etiqueta;
  const CampoPassword({super.key, required this.etiqueta});

  @override
  State<CampoPassword> createState() => _CampoPasswordState();
}

class _CampoPasswordState extends State<CampoPassword> {
  bool oculto = true; // estado del texto

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: oculto,
      decoration: decoCampo(
        widget.etiqueta,
        'assets/images/ico_clave.png',
        sufijo: IconButton(
          icon: Image.asset('assets/images/ico_ojo.png', width: 22),
          onPressed: () => setState(() => oculto = !oculto),
        ),
      ),
    );
  }
}

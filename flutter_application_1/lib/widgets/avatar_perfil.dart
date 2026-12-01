import 'package:flutter/material.dart';

// Avatar del usuario (icono sobre fondo beige)
class AvatarPerfil extends StatelessWidget {
  final double radio;
  const AvatarPerfil({super.key, this.radio = 22});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radio,
      backgroundColor: const Color(0xFFE8D5BD),
      child: Image.asset('assets/images/ico_usuario.png', width: radio),
    );
  }
}

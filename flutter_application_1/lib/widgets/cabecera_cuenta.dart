import 'package:flutter/material.dart';

// Flecha, logo y título de la cuenta
class CabeceraCuenta extends StatelessWidget {
  const CabeceraCuenta({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            Expanded(
              child: Center(child: Image.asset('assets/images/logo.png', height: 60)),
            ),
            const SizedBox(width: 48), // equilibra la flecha
          ],
        ),
        const Text(
          'Detalles de la Cuenta',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

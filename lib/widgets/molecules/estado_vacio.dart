import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class EstadoVacio extends StatelessWidget {
  final String mensaje;
  const EstadoVacio(this.mensaje, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off, size: 32, color: AppColors.grafito),
          const SizedBox(height: 8),
          Text(
            mensaje,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.gris),
          ),
        ],
      ),
    );
  }
}

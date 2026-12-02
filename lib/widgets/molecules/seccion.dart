import 'package:flutter/material.dart';
import '../../style/style.dart';

class Seccion extends StatelessWidget {
  final String titulo;
  final Widget hijo;

  const Seccion({super.key, required this.titulo, required this.hijo});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(titulo, style: AppStyles.tituloDialogo),
        const SizedBox(height: 12),
        hijo,
      ],
    );
  }
}

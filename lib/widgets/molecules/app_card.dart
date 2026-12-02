import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';

class AppCard extends StatelessWidget {
  final String titulo;
  final String? subtitulo;
  final String? icono;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.titulo,
    this.subtitulo,
    this.icono,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppStyles.card, // lo defines en style.dart
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icono != null) AppIcon(icono!, tamano: 28),
            const SizedBox(height: 8),
            Text(titulo, style: AppStyles.tituloDialogo),
            if (subtitulo != null)
              Text(subtitulo!, style: AppStyles.textoDialogo),
          ],
        ),
      ),
    );
  }
}

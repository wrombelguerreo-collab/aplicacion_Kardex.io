import 'package:flutter/material.dart';
import '../style/style.dart';

class ShowDialog extends StatelessWidget {
  final String title;
  final String content;

  const ShowDialog({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.carbon,
      shape: AppStyles.formaDialogo,
      title: Text(title, style: AppStyles.tituloDialogo),
      content: Text(content, style: AppStyles.textoDialogo),
      actions: [
        ElevatedButton(
          style: AppStyles.boton,
          onPressed: () => Navigator.pop(context),
          child: const Text('Cerrar', style: AppStyles.textoboton),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class TituloConSubtitulo extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final int lineasTitulo;

  const TituloConSubtitulo({
    super.key,
    required this.titulo,
    required this.subtitulo,
    this.lineasTitulo = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titulo,
          maxLines: lineasTitulo,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.tituloItem,
        ),
        const SizedBox(height: 2),
        Text(
          subtitulo,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.textoSecundario,
        ),
      ],
    );
  }
}

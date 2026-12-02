import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class DatoVertical extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const DatoVertical(this.etiqueta, this.valor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(etiqueta, style: AppStyles.textoSecundario),
        const SizedBox(height: 2),
        Text(
          valor,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppStyles.valorDato,
        ),
      ],
    );
  }
}

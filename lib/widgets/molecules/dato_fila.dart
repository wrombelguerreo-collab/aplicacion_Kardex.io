import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';

class DatoFila extends StatelessWidget {
  final String etiqueta;
  final String valor;

  const DatoFila(this.etiqueta, this.valor, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(etiqueta, style: AppStyles.textoSecundario),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            valor,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppStyles.valorDato.copyWith(fontSize: 13),
          ),
        ),
      ],
    );
  }
}

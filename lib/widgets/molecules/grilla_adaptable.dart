import 'package:flutter/material.dart';

class GrillaAdaptable extends StatelessWidget {
  final List<Widget> children;
  final bool unaColumna;
  final double anchoMin;
  final double anchoMinAngosto;
  final double hueco;
  final int maxColumnas;

  const GrillaAdaptable({
    super.key,
    required this.children,
    this.unaColumna = false,
    this.anchoMin = 280,
    this.anchoMinAngosto = 150,
    this.hueco = 12,
    this.maxColumnas = 6,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final double minimo = c.maxWidth < 600 ? anchoMinAngosto : anchoMin;
        final int columnas = unaColumna
            ? 1
            : ((c.maxWidth + hueco) / (minimo + hueco)).floor().clamp(
                1,
                maxColumnas,
              );
        final double ancho = (c.maxWidth - hueco * (columnas - 1)) / columnas;

        return Wrap(
          spacing: hueco,
          runSpacing: hueco,
          children: [
            for (final w in children) SizedBox(width: ancho, child: w),
          ],
        );
      },
    );
  }
}

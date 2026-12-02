import 'package:flutter/material.dart';

class ColumnaTabla {
  /// Peso del ancho cuando no hay ancho fijo.
  final int flex;
  final double? ancho;
  final Alignment alineacion;

  const ColumnaTabla({
    this.flex = 1,
    this.ancho,
    this.alineacion = Alignment.centerLeft,
  });
}

class FilaTabla extends StatelessWidget {
  final List<ColumnaTabla> columnas;
  final List<Widget> celdas;
  final EdgeInsetsGeometry padding;
  final double hueco;

  FilaTabla({
    super.key,
    required this.columnas,
    required this.celdas,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.hueco = 12,
  }) : assert(columnas.length == celdas.length);

  Widget _celda(ColumnaTabla col, Widget child) {
    final Widget contenido = Align(
      alignment: col.alineacion,
      heightFactor: 1,
      child: child,
    );

    return col.ancho != null
        ? SizedBox(width: col.ancho, child: contenido)
        : Expanded(flex: col.flex, child: contenido);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          for (int i = 0; i < columnas.length; i++) ...[
            if (i > 0) SizedBox(width: hueco),
            _celda(columnas[i], celdas[i]),
          ],
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:widgets/widgets/atoms/chip_filtro.dart';

class FiltroChips<T> extends StatelessWidget {
  final List<T> opciones;
  final T seleccionado;
  final String Function(T) etiqueta;
  final ValueChanged<T> onSelect;

  /// true: ocupa todo el ancho y se desplaza de lado.
  /// false: mide lo que miden sus chips (sirve para centrarlo).
  final bool desplazable;

  const FiltroChips({
    super.key,
    required this.opciones,
    required this.seleccionado,
    required this.etiqueta,
    required this.onSelect,
    this.desplazable = true,
  });

  Widget _chip(T opcion) {
    return ChipFiltro(
      texto: etiqueta(opcion),
      activo: opcion == seleccionado,
      onTap: () => onSelect(opcion),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!desplazable) {
      return SizedBox(
        height: 44,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < opciones.length; i++) ...[
              if (i > 0) const SizedBox(width: 8),
              _chip(opciones[i]),
            ],
          ],
        ),
      );
    }

    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: opciones.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) => _chip(opciones[i]),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/atoms/boton_desplegable.dart';

class FiltroDesplegable<T> extends StatelessWidget {
  final String titulo;

  /// La primera opción se considera la de "sin filtro".
  final List<T> opciones;
  final T seleccionado;
  final String Function(T) etiqueta;
  final ValueChanged<T> onSelect;

  const FiltroDesplegable({
    super.key,
    required this.titulo,
    required this.opciones,
    required this.seleccionado,
    required this.etiqueta,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final bool activo = seleccionado != opciones.first;

    return PopupMenuButton<int>(
      tooltip: '',
      position: PopupMenuPosition.under,
      offset: const Offset(0, 6),
      color: AppColors.carbon,
      surfaceTintColor: Colors.transparent,
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: AppColors.grafito),
      ),
      onSelected: (i) => onSelect(opciones[i]),
      itemBuilder: (context) => [
        for (int i = 0; i < opciones.length; i++)
          PopupMenuItem<int>(
            value: i,
            child: _Opcion(
              texto: etiqueta(opciones[i]),
              activa: opciones[i] == seleccionado,
            ),
          ),
      ],
      child: BotonDesplegable(
        etiqueta: titulo,
        valor: activo ? etiqueta(seleccionado) : null,
        activo: activo,
      ),
    );
  }
}

class _Opcion extends StatelessWidget {
  final String texto;
  final bool activa;

  const _Opcion({required this.texto, required this.activa});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 22,
          child: activa
              ? Icon(Icons.check, size: 16, color: AppColors.arena)
              : null,
        ),
        Text(
          texto,
          style: TextStyle(
            fontSize: 14,
            color: activa ? AppColors.arena : AppColors.gris,
            fontWeight: activa ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

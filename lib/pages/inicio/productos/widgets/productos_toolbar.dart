import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/models/tipo_vista.dart';
import 'package:widgets/widgets/atoms/buscador.dart';
import 'package:widgets/widgets/molecules/filtro_chips.dart';
import 'package:widgets/widgets/molecules/vista_toggle.dart';

class ProductosToolbar extends StatelessWidget {
  final String query;
  final ValueChanged<String> onBuscar;
  final TipoVista vista;
  final ValueChanged<TipoVista> onVista;
  final FiltroStock filtro;
  final ValueChanged<FiltroStock> onFiltro;

  const ProductosToolbar({
    super.key,
    required this.query,
    required this.onBuscar,
    required this.vista,
    required this.onVista,
    required this.filtro,
    required this.onFiltro,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Buscador(
                hint: 'Nombre o SKU',
                valorInicial: query,
                onChanged: onBuscar,
              ),
            ),
            const SizedBox(width: 12),
            VistaToggle(vista: vista, onSelect: onVista),
          ],
        ),
        const SizedBox(height: 12),
        FiltroChips<FiltroStock>(
          opciones: FiltroStock.values,
          seleccionado: filtro,
          etiqueta: (f) => f.etiqueta,
          onSelect: onFiltro,
        ),
      ],
    );
  }
}

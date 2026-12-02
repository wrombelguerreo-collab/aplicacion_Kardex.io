import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/models/tipo_vista.dart';
import 'package:widgets/widgets/atoms/app_icons.dart';
import 'package:widgets/widgets/atoms/boton_primario.dart';
import 'package:widgets/widgets/atoms/buscador.dart';
import 'package:widgets/widgets/molecules/filtro_desplegable.dart';
import 'package:widgets/widgets/molecules/vista_toggle.dart';

class InventarioToolbar extends StatelessWidget {
  final String query;
  final ValueChanged<String> onBuscar;
  final TipoVista vista;
  final ValueChanged<TipoVista> onVista;
  final List<String> almacenes;
  final String? almacen;
  final ValueChanged<String?> onAlmacen;
  final FiltroStock filtro;
  final ValueChanged<FiltroStock> onFiltro;
  final VoidCallback onNuevo;

  const InventarioToolbar({
    super.key,
    required this.query,
    required this.onBuscar,
    required this.vista,
    required this.onVista,
    required this.almacenes,
    required this.almacen,
    required this.onAlmacen,
    required this.filtro,
    required this.onFiltro,
    required this.onNuevo,
  });

  @override
  Widget build(BuildContext context) {
    final Widget buscador = Buscador(
      hint: 'Nombre o SKU',
      valorInicial: query,
      onChanged: onBuscar,
    );

    final Widget filtroAlmacen = FiltroDesplegable<String?>(
      titulo: 'Almacén',
      opciones: [null, ...almacenes],
      seleccionado: almacen,
      etiqueta: (a) => a ?? 'Todos',
      onSelect: onAlmacen,
    );

    final Widget filtroEstado = FiltroDesplegable<FiltroStock>(
      titulo: 'Estado',
      opciones: FiltroStock.values,
      seleccionado: filtro,
      etiqueta: (f) => f.etiqueta,
      onSelect: onFiltro,
    );

    final Widget toggle = VistaToggle(vista: vista, onSelect: onVista);

    return LayoutBuilder(
      builder: (context, c) {
        // Con espacio: todo en una sola línea.
        if (c.maxWidth >= 860) {
          return Row(
            children: [
              Expanded(child: buscador),
              const SizedBox(width: 12),
              filtroAlmacen,
              const SizedBox(width: 12),
              filtroEstado,
              const SizedBox(width: 12),
              toggle,
              const SizedBox(width: 12),
              BotonPrimario(
                texto: 'Nuevo producto',
                icono: AppIcons.agregar,
                onTap: onNuevo,
              ),
            ],
          );
        }

        // Pantalla angosta: buscador arriba y el resto debajo.
        // Pantalla angosta: el botón va junto al buscador; filtros debajo.
        final bool movil = c.maxWidth < 560;

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: buscador),
                const SizedBox(width: 8),
                BotonPrimario(
                  texto: 'Nuevo producto',
                  icono: AppIcons.agregar,
                  onTap: onNuevo,
                  soloIcono: movil,
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [filtroAlmacen, filtroEstado, toggle],
            ),
          ],
        );
      },
    );
  }
}

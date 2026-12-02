import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/models/tipo_vista.dart';
import 'package:widgets/pages/inicio/inventario/widgets/existencia_card.dart';
import 'package:widgets/pages/inicio/inventario/widgets/inventario_tabla.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/molecules/estado_vacio.dart';
import 'package:widgets/widgets/molecules/grilla_adaptable.dart';

class InventarioListado extends StatelessWidget {
  final List<Producto> productos;
  final int total;
  final TipoVista vista;

  const InventarioListado({
    super.key,
    required this.productos,
    required this.total,
    required this.vista,
  });

  @override
  Widget build(BuildContext context) {
    final bool esLista = vista == TipoVista.lista;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (productos.isEmpty)
          const EstadoVacio(
            'Sin resultados. Prueba con otra búsqueda o filtro.',
          )
        else
          LayoutBuilder(
            builder: (context, c) {
              if (esLista && c.maxWidth >= 760) {
                return InventarioTabla(productos: productos);
              }

              return GrillaAdaptable(
                unaColumna: esLista,
                children: [
                  for (final p in productos) ExistenciaCard(producto: p),
                ],
              );
            },
          ),
        const SizedBox(height: 16),
        Text(
          '${productos.length} de $total productos · datos de demostración',
          textAlign: TextAlign.center,
          style: TextStyle(color: AppColors.gris, fontSize: 12),
        ),
      ],
    );
  }
}

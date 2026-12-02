import 'package:flutter/material.dart';
import 'package:widgets/models/producto.dart';
import 'package:widgets/models/tipo_vista.dart';
import 'package:widgets/style/style.dart';
import 'package:widgets/widgets/molecules/estado_vacio.dart';
import 'package:widgets/widgets/molecules/grilla_adaptable.dart';
import 'package:widgets/widgets/molecules/producto_card.dart';

class ProductosListado extends StatelessWidget {
  final List<Producto> productos;
  final int total;
  final TipoVista vista;

  const ProductosListado({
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
          const EstadoVacio('Sin resultados. Prueba con otro nombre o SKU.')
        else
          GrillaAdaptable(
            unaColumna: esLista,
            children: [
              for (final p in productos)
                ProductoCard(producto: p, compacta: !esLista),
            ],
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

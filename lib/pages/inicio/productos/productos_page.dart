import 'package:flutter/material.dart';
import 'package:widgets/pages/inicio/productos/productos_estado.dart';
import 'package:widgets/pages/inicio/productos/widgets/productos_listado.dart';
import 'package:widgets/pages/inicio/productos/widgets/productos_toolbar.dart';
import 'package:widgets/widgets/templates/pagina_scroll.dart';

class ProductosPage extends StatelessWidget {
  const ProductosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: productosEstado,
      builder: (context, _) {
        final e = productosEstado;

        return PaginaScroll(
          titulo: 'Productos',
          children: [
            ProductosToolbar(
              query: e.query,
              onBuscar: e.buscar,
              vista: e.vista,
              onVista: e.cambiarVista,
              filtro: e.filtro,
              onFiltro: e.filtrar,
            ),
            const SizedBox(height: 16),
            ProductosListado(
              productos: e.visibles,
              total: e.total,
              vista: e.vista,
            ),
          ],
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:widgets/pages/inicio/inventario/inventario_estado.dart';
import 'package:widgets/pages/inicio/inventario/widgets/inventario_listado.dart';
import 'package:widgets/pages/inicio/inventario/widgets/inventario_resumen.dart';
import 'package:widgets/pages/inicio/inventario/widgets/inventario_toolbar.dart';
import 'package:widgets/widgets/templates/pagina_scroll.dart';

class InventarioPage extends StatelessWidget {
  const InventarioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: inventarioEstado,
      builder: (context, _) {
        final e = inventarioEstado;

        return PaginaScroll(
          titulo: 'Inventario',
          children: [
            InventarioResumen(
              valorTotal: e.valorTotal,
              unidades: e.unidades,
              porReponer: e.porReponer,
              agotados: e.agotados,
            ),
            const SizedBox(height: 16),
            InventarioToolbar(
              query: e.query,
              onBuscar: e.buscar,
              vista: e.vista,
              onVista: e.cambiarVista,
              almacenes: e.almacenes,
              almacen: e.almacen,
              onAlmacen: e.elegirAlmacen,
              filtro: e.filtro,
              onFiltro: e.filtrar,
              onNuevo: () {}, // pendiente: abrir el formulario
            ),
            const SizedBox(height: 16),
            InventarioListado(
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

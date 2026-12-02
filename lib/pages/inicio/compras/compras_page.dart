import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class ComprasPage extends StatelessWidget {
  const ComprasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Compras',
      subtitulo: 'Órdenes a proveedores',
      accion: 'Nueva compra',
      children: [
        const DemoKpis(
          items: [
            ('Compras del mes', 'S/ 12,300', '24 órdenes'),
            ('Pendientes', '3', 'por recibir'),
            ('Recibidas', '20', 'este mes'),
            ('Anuladas', '1', 'este mes'),
          ],
        ),
        const SizedBox(height: 16),
        DemoTable(
          titulo: 'Órdenes de compra',
          encabezados: const ['Orden', 'Proveedor', 'Fecha', 'Total', 'Estado'],
          filas: const [
            ['OC-0024', 'Proveedor A', '30/11/2026', 'S/ 860.00', 'Pendiente'],
            ['OC-0023', 'Proveedor B', '27/11/2026', 'S/ 1,240.00', 'Recibida'],
            ['OC-0022', 'Proveedor C', '25/11/2026', 'S/ 430.00', 'Recibida'],
            ['OC-0021', 'Proveedor A', '22/11/2026', 'S/ 310.00', 'Anulada'],
          ],
          estados: const ['Pendiente', 'Recibida', 'Recibida', 'Anulada'],
        ),
      ],
    );
  }
}

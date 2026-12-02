import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class VentasPage extends StatelessWidget {
  const VentasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Ventas',
      subtitulo: 'Registro de ventas',
      accion: 'Nueva venta',
      children: [
        const DemoKpis(
          items: [
            ('Hoy', 'S/ 1,280', '16 ventas'),
            ('Mes', 'S/ 28,900', '412 ventas'),
            ('Ticket promedio', 'S/ 70.15', 'este mes'),
            ('Anuladas', '4', 'este mes'),
          ],
        ),
        const SizedBox(height: 16),
        DemoTable(
          titulo: 'Ventas recientes',
          encabezados: const [
            'Comprobante',
            'Cliente',
            'Fecha',
            'Total',
            'Estado',
          ],
          filas: const [
            ['B001-0412', 'Cliente 1', '30/11/2026', 'S/ 45.50', 'Pagada'],
            ['B001-0411', 'Cliente 2', '30/11/2026', 'S/ 128.00', 'Pagada'],
            ['F001-0098', 'Cliente 3', '30/11/2026', 'S/ 640.00', 'Pendiente'],
            ['B001-0410', 'Cliente 4', '29/11/2026', 'S/ 22.50', 'Anulada'],
          ],
          estados: const ['Pagada', 'Pagada', 'Pendiente', 'Anulada'],
        ),
      ],
    );
  }
}

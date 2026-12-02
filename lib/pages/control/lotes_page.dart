import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class LotesPage extends StatelessWidget {
  const LotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Lotes y vencimientos',
      subtitulo: 'Control de fechas de caducidad',
      accion: 'Nuevo lote',
      children: [
        const DemoKpis(
          items: [
            ('Lotes activos', '36', 'registrados'),
            ('Por vencer', '6', 'en 30 días'),
            ('Vencidos', '2', 'retirar'),
            ('Vigentes', '28', 'lotes'),
          ],
        ),
        const SizedBox(height: 16),
        DemoTable(
          titulo: 'Lotes',
          encabezados: const [
            'Producto',
            'Lote',
            'Vence',
            'Cantidad',
            'Estado',
          ],
          filas: const [
            ['Leche 400 g', 'L-2041', '15/12/2026', '24', 'Por vencer'],
            ['Yogurt 1 L', 'L-2038', '25/11/2026', '6', 'Vencido'],
            ['Galletas surtidas', 'L-2030', '10/05/2027', '80', 'Vigente'],
          ],
          estados: const ['Por vencer', 'Vencido', 'Vigente'],
        ),
      ],
    );
  }
}

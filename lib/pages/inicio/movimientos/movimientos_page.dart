import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class MovimientosPage extends StatelessWidget {
  const MovimientosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Movimientos',
      subtitulo: 'Entradas, salidas y ajustes',
      accion: 'Registrar movimiento',
      children: [
        const DemoKpis(
          items: [
            ('Entradas', '64', 'este mes'),
            ('Salidas', '112', 'este mes'),
            ('Ajustes', '7', 'este mes'),
            ('Traslados', '11', 'este mes'),
          ],
        ),
        const SizedBox(height: 16),
        DemoTable(
          titulo: 'Historial',
          encabezados: const [
            'Producto',
            'Fecha',
            'Cantidad',
            'Usuario',
            'Tipo',
          ],
          filas: const [
            ['Leche 400 g', '30/11/2026', '+48', 'Usuario 1', 'Entrada'],
            ['Arroz 5 kg', '30/11/2026', '-6', 'Usuario 2', 'Salida'],
            ['Azúcar 1 kg', '29/11/2026', '-2', 'Usuario 1', 'Ajuste'],
            ['Fideos 500 g', '28/11/2026', '+60', 'Usuario 3', 'Entrada'],
          ],
          estados: const ['Entrada', 'Salida', 'Ajuste', 'Entrada'],
        ),
      ],
    );
  }
}

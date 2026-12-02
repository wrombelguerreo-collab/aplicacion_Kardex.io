import 'package:flutter/material.dart';
import 'package:widgets/pages/demo_page_helpers.dart';

class PanelPage extends StatelessWidget {
  const PanelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DemoPage(
      titulo: 'Panel principal',
      subtitulo: 'Resumen general del negocio',
      accion: 'Nueva venta',
      children: [
        DemoKpis(
          items: const [
            ('Ventas de hoy', 'S/ 1,280', '16 ventas'),
            ('Productos', '248', 'en 12 categorías'),
            ('Stock bajo', '9', 'requieren reposición'),
            ('Valor del inventario', 'S/ 42,500', 'al costo'),
          ],
        ),
        const SizedBox(height: 16),
        DemoBarChart(
          titulo: 'Ventas de la semana',
          datos: const [
            ('Lun', 160),
            ('Mar', 210),
            ('Mié', 190),
            ('Jue', 250),
            ('Vie', 290),
            ('Sáb', 310),
            ('Dom', 200),
          ],
        ),
        const SizedBox(height: 16),
        DemoTable(
          titulo: 'Productos con stock bajo',
          encabezados: const [
            'Producto',
            'Categoría',
            'Stock',
            'Mínimo',
            'Estado',
          ],
          filas: const [
            ['Arroz 5 kg', 'Abarrotes', '4', '10', 'Bajo'],
            ['Aceite 1 L', 'Abarrotes', '0', '12', 'Agotado'],
            ['Detergente 800 g', 'Limpieza', '3', '6', 'Bajo'],
          ],
          estados: const ['Bajo', 'Agotado', 'Bajo'],
        ),
      ],
    );
  }
}
